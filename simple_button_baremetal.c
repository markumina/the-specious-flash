/***************************************************************************//**
 * @file
 * @brief Simple button baremetal examples functions
 *******************************************************************************
 * # License
 * <b>Copyright 2020 Silicon Laboratories Inc. www.silabs.com</b>
 *******************************************************************************
 *
 * The licensor of this software is Silicon Laboratories Inc. Your use of this
 * software is governed by the terms of Silicon Labs Master Software License
 * Agreement (MSLA) available at
 * www.silabs.com/about-us/legal/master-software-license-agreement. This
 * software is distributed to you in Source Code format and is governed by the
 * sections of the MSLA applicable to Source Code.
 *
 ******************************************************************************/

#include <stdbool.h>
#include <stdint.h>

#include "em_core.h"
#include "sl_simple_button_instances.h"
#include "sl_simple_led_instances.h"
#include "sl_sleeptimer.h"
#include "simple_button_baremetal.h"

/*******************************************************************************
 *******************************   DEFINES   ***********************************
 ******************************************************************************/

#ifndef BUTTON_INSTANCE_0
#define BUTTON_INSTANCE_0   sl_button_btn0
#endif

#ifndef LED_INSTANCE_0
#define LED_INSTANCE_0      sl_led_led0
#endif

#define INITIAL_ADAPTATION_PRESSES 20U
#define MIN_ADAPTATION_PRESSES      5U
#define ADAPTATION_VARIATION_MASK   0x07U
#define PROBES_PER_RUN              3U
#define ADAPTATION_DELAY_MS       100U
#define PROBE_DELAY_MS              1U
#define PULSE_WIDTH_MS             20U
#define RELEASE_STABLE_MS          15U

typedef enum {
  WAITING_FOR_RELEASE,
  WAITING_FOR_PRESS,
  WAITING_TO_FLASH,
  FLASH_ON,
  EXPERIMENT_COMPLETE
} experiment_state_t;

static volatile bool press_armed;
static volatile bool press_pending;
static volatile uint32_t press_tick;

static experiment_state_t experiment_state;
static uint8_t adaptation_presses_remaining;
static uint8_t completed_probes;
static uint32_t accepted_press_tick;
static uint32_t flash_delay_ticks;
static uint32_t pulse_started_tick;
static uint32_t release_started_tick;
static uint32_t pulse_width_ticks;
static uint32_t release_stable_ticks;
static bool release_timer_running;

/*******************************************************************************
 **************************  LOCAL FUNCTIONS   *********************************
 ******************************************************************************/

static bool interval_elapsed(uint32_t now, uint32_t start, uint32_t interval)
{
  return (uint32_t)(now - start) >= interval;
}

static uint8_t next_adaptation_run(uint32_t timestamp)
{
  uint32_t mixed_timestamp;

  mixed_timestamp = timestamp ^ (timestamp >> 8U) ^ (timestamp >> 16U);
  return (uint8_t)(MIN_ADAPTATION_PRESSES
                   + (mixed_timestamp & ADAPTATION_VARIATION_MASK));
}

static uint32_t delay_for_press(uint32_t timestamp)
{
  uint16_t delay_ms = ADAPTATION_DELAY_MS;

  if (adaptation_presses_remaining > 0U) {
    adaptation_presses_remaining--;
  } else {
    completed_probes++;
    delay_ms = PROBE_DELAY_MS;
    if (completed_probes < PROBES_PER_RUN) {
      // Human press timing keeps the next probe spacing unpredictable.
      adaptation_presses_remaining = next_adaptation_run(timestamp);
    }
  }

  return sl_sleeptimer_ms_to_tick(delay_ms);
}

static bool take_pending_press(uint32_t *timestamp)
{
  bool available;
  CORE_DECLARE_IRQ_STATE;

  CORE_ENTER_CRITICAL();
  available = press_pending;
  if (available) {
    *timestamp = press_tick;
    press_pending = false;
  }
  CORE_EXIT_CRITICAL();

  return available;
}

static bool arm_button_if_released(void)
{
  bool armed = false;
  CORE_DECLARE_IRQ_STATE;

  CORE_ENTER_CRITICAL();
  if (sl_button_get_state(&BUTTON_INSTANCE_0) == SL_SIMPLE_BUTTON_RELEASED) {
    press_armed = true;
    armed = true;
  }
  CORE_EXIT_CRITICAL();

  return armed;
}

static void qualify_button_release(void)
{
  uint32_t now;

  if (sl_button_get_state(&BUTTON_INSTANCE_0) != SL_SIMPLE_BUTTON_RELEASED) {
    release_timer_running = false;
    return;
  }

  now = sl_sleeptimer_get_tick_count();
  if (!release_timer_running) {
    release_started_tick = now;
    release_timer_running = true;
    return;
  }

  if (interval_elapsed(now, release_started_tick, release_stable_ticks)) {
    if (arm_button_if_released()) {
      experiment_state = WAITING_FOR_PRESS;
    } else {
      release_timer_running = false;
    }
  }
}

/*******************************************************************************
 **************************   GLOBAL FUNCTIONS   *******************************
 ******************************************************************************/

/***************************************************************************//**
 * Initialize example.
 ******************************************************************************/
void simple_button_init(void)
{
  press_armed = false;
  press_pending = false;
  adaptation_presses_remaining = INITIAL_ADAPTATION_PRESSES;
  completed_probes = 0U;
  pulse_width_ticks = sl_sleeptimer_ms_to_tick(PULSE_WIDTH_MS);
  release_stable_ticks = sl_sleeptimer_ms_to_tick(RELEASE_STABLE_MS);
  release_timer_running = false;
  experiment_state = WAITING_FOR_RELEASE;
  sl_led_turn_off(&LED_INSTANCE_0);
}

/***************************************************************************//**
 * Ticking function.
 ******************************************************************************/
void simple_button_process_action(void)
{
  uint32_t now;

  switch (experiment_state) {
    case WAITING_FOR_RELEASE:
      qualify_button_release();
      break;

    case WAITING_FOR_PRESS:
      if (take_pending_press(&accepted_press_tick)) {
        flash_delay_ticks = delay_for_press(accepted_press_tick);
        experiment_state = WAITING_TO_FLASH;
      }
      break;

    case WAITING_TO_FLASH:
      now = sl_sleeptimer_get_tick_count();
      if (interval_elapsed(now, accepted_press_tick, flash_delay_ticks)) {
        sl_led_turn_on(&LED_INSTANCE_0);
        pulse_started_tick = sl_sleeptimer_get_tick_count();
        experiment_state = FLASH_ON;
      }
      break;

    case FLASH_ON:
      now = sl_sleeptimer_get_tick_count();
      if (interval_elapsed(now, pulse_started_tick, pulse_width_ticks)) {
        sl_led_turn_off(&LED_INSTANCE_0);
        release_timer_running = false;
        if (completed_probes == PROBES_PER_RUN) {
          experiment_state = EXPERIMENT_COMPLETE;
        } else {
          experiment_state = WAITING_FOR_RELEASE;
        }
      }
      break;

    case EXPERIMENT_COMPLETE:
      break;

    default:
      sl_led_turn_off(&LED_INSTANCE_0);
      experiment_state = EXPERIMENT_COMPLETE;
      break;
  }
}

/***************************************************************************//**
 * Callback on button change.
 ******************************************************************************/
void sl_button_on_change(const sl_button_t *handle)
{
  uint32_t timestamp;

  if (handle != &BUTTON_INSTANCE_0) {
    return;
  }

  timestamp = sl_sleeptimer_get_tick_count();
  if ((sl_button_get_state(handle) == SL_SIMPLE_BUTTON_PRESSED)
      && press_armed) {
    press_armed = false;
    press_tick = timestamp;
    press_pending = true;
  }
}

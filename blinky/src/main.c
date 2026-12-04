/*
 * Copyright (c) 2016 Intel Corporation
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <stdio.h>
#include <zephyr/kernel.h>
#include <zephyr/drivers/led.h>

/* 1000 msec = 1 sec */
#define SLEEP_TIME_MS   1000

/* The devicetree node identifier for the "led0" alias. */
#define GREEN_LED_NODE DT_ALIAS(led0)

/* Using the device instead */
#define LED_CTRL_NODE DT_PATH(leds)
#define RED_LED       DT_NODE_CHILD_IDX(DT_NODELABEL(red_led_4))

static const struct device *const led_dev = DEVICE_DT_GET(LED_CTRL_NODE);

/*
 * A build error on this line means your board is unsupported.
 * See the sample documentation for information on how to fix this.
 */
static const struct led_dt_spec green_led = LED_DT_SPEC_GET(GREEN_LED_NODE);

int main(void)
{
	if (!led_is_ready_dt(&green_led)) {
		return 0;
	}
	if (!device_is_ready(led_dev)) {
		return 0;
	}
	while (1) {
		led_on_dt(&green_led);
		led_off(led_dev, RED_LED);
		k_msleep(1000);
		led_off_dt(&green_led);
		led_on(led_dev, RED_LED);
		k_msleep(1000);
	}
	return 0;
}

# Sim Controller Bridge

macOS menu bar and Windows tray apps for sending game controllers and keyboard input to a WPILib robot simulator. Both use the standard HALSim WebSocket protocol, with no dependency on a robot source checkout.

## Build

- macOS 13 or later, with Xcode command line tools: `./macos/build-app.sh`. This builds and installs the app in Applications. Use `./macos/build-app.sh --no-install` to build without replacing a running app or resetting its permissions.
- Windows app, cross-built on macOS or Linux with Mono (`csc` and `mono` on PATH): `./windows/build.sh`. Output: `windows/build/Sim Controller Bridge (Windows).zip`. See the [Windows guide](windows/README.md) for .NET Framework 4.8, SDL2 and optional ViGEmBus setup.

On macOS the installed app needs Accessibility and Input Monitoring for keyboard input; game controllers need neither. The application identifier and settings locations are unchanged, so existing installations keep their settings.

## Use with Team 1208 robot code

Clone this repo alongside [2026CampClaude](https://github.com/LJMOO7/2026CampClaude); neither checkout has to be inside the other.

1. In the robot checkout, run `./gradlew simulateJava` using the WPILib Java 17 JDK.
2. In the simulator GUI choose **DS → Turn off DS** so it does not overwrite bridge input.
3. Open the bridge. Its default endpoint is `ws://localhost:3300/wpilibws`.
4. Assign the driver to joystick 0 and operator to joystick 1. Keyboard controls, controller priority, mode and alliance selection work as before.

The bridge enables Teleop when it connects to a newly started sim. Disable it before configuring inputs if needed. Quit other bridge instances before connecting: only one WebSocket client can use the simulator at a time. Replays and `-PheadlessSim` disable live HAL extensions by default.

The robot serves its field pather on port 5800. The page source and browser keyboard tests live in [field-pather](https://github.com/LJMOO7/field-pather). The robot downloads a pinned copy before deployment or simulation; the robot-side joystick mappings stay in [2026CampClaude](https://github.com/LJMOO7/2026CampClaude). No submodule or bridge source is required to build or deploy the robot.

## Tests

Run `./windows/test.sh` with Mono for shared logic, controller mapping, settings compatibility, and WebSocket connection/reconnection tests against a fake simulator.

For Team 1208 end-to-end integration, start its simulator and run `./windows/test.sh --sim`. These optional tests use its CAN IDs (trapdoor 6, drive motor 11) to check opening/closing, driving, slow mode and disable behavior. To use an isolated simulator, set `HALSIMWS_PORT=3301` when starting it and run `SIMULATOR_URL=ws://localhost:3301/wpilibws ./windows/test.sh --sim`. Leave the simulator GUI Driver Station and other bridges off on that endpoint.

## Source history

Extracted from `LJMOO7/2026CampClaude` at commit `778eb17a34a4816f9dfd9a52e12ecf297c25932d`. The history of both original bridge directories is preserved, with paths renamed to `macos/` and `windows/`. Original robot instructions remain in the [team guide](https://github.com/LJMOO7/1208-robot-documentation).

# Releases

## Unreleased

  - Close the connection with status code 1007 (invalid payload) instead of 1002 (protocol error) when a text message or a close reason is not valid UTF-8, as specified by RFC 6455.
  - Require `securerandom` in `Protocol::WebSocket::Frame`, so masked frames can be created when nothing else has loaded it.

## v0.21.3

  - Adopt reviewed GitHub release pull requests, RubyGems Trusted Publishing, and release attestations instead of legacy certificate signing.

## v0.21.2

  - Fix JSON 3 compatibility by applying `symbolize_names` only when parsing incoming messages. `Coder::JSON` is now a module with fixed parsing and generation behavior; pass a different coder to customize serialization.

## v0.21.1

  - If `Connection#close_write` fails, the connection will now be fully closed to prevent hanging connections.

## v0.21.0

  - All frame reading and writing logic has been consolidated into `Framer` to improve performance.

## v0.20.2

  - Fix error messages for `Frame` to be more descriptive.

## v0.20.1

  - Revert masking enforcement option introduced in v0.20.0 due to compatibility issues.

## v0.20.0

  - Introduce option `requires_masking` to `Framer` for enforcing masking on received frames.

## v0.19.1

  - Ensure ping reply payload is packed correctly.

## v0.19.0

  - Default to empty string for message buffer when no data is provided.

## v0.18.0

  - Add `PingMessage` alongside `TextMessage` and `BinaryMessage` for a consistent message interface.
  - Remove `JSONMessage` (use application-level encoding instead).

## v0.17.0

  - Introduce `#close_write` and `#shutdown` methods on `Connection` for more precise connection lifecycle control.

## v0.16.0

  - Move `#send` logic into `Message` for better encapsulation.
  - Improve error handling when a `nil` message is passed.

## v0.15.0

  - Require `Message` class by default.

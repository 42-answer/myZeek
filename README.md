# Zeek Modbus RTU Extension

This repository extends Zeek with Modbus RTU visibility, response correlation, and
anomaly-detection policies for industrial traffic. The project was built to model
real Modbus RTU deployments, instrument the protocol at the Zeek script layer,
and surface security-relevant behavior such as unsafe register writes, missing
responses, unsolicited responses, and flood-style abuse.

The implementation is centered around three layers:

1. Spicy-backed Modbus RTU analyzers registered on TCP/5020.
2. Zeek event handlers that normalize requests, responses, and exceptions into
   structured logs.
3. Detection scripts that encode operational security rules derived from real
   protocol behavior.

```mermaid
flowchart LR
    A[Modbus RTU traffic over TCP/5020] --> B[Spicy analyzers]
    B --> C[Zeek events]
    C --> D[Structured logging]
    C --> E[Detection rules]
    D --> F[modbus_rtu.log and scenario-specific logs]
    E --> G[Critical write, flood, missing response, unsolicited response]
```

## What This Repository Adds

### Protocol coverage

The repository wires Zeek to the following Modbus RTU event families:

- `modbus_rtu_frame` for request parsing.
- `modbus_rtu_response` for generic response parsing.
- `modbus_rtu_register_response` for register-bearing responses.
- `modbus_rtu_multiple_write` for function codes 15 and 16.
- `modbus_rtu_write_response` for write acknowledgements.
- `modbus_rtu_exception` for exception codes.
- `modbus_rtu_diagnostic_request` and `modbus_rtu_diagnostic_response`.
- `modbus_rtu_mask_write_request` and `modbus_rtu_mask_write_response`.
- `modbus_rtu_fifo_request` and `modbus_rtu_fifo_response`.

The example policies register the analyzers on `5020/tcp`, which matches the
deployment model used in this project.

### Structured logging

`modbus_rtu_logging.zeek` creates the `ModbusRTU::LOG` stream and records:

- timestamp, connection UID, and connection tuple
- slave address and function code
- semantic operation label
- request metadata such as starting register, quantity, and byte count
- diagnostic and mask-write fields where relevant
- register vectors for register responses

This gives downstream tooling a single normalized telemetry source for request,
response, and exception analysis.

### Behavioral and security rules

The `modbus_rules/` directory contains the project’s higher-value detections and
operational debugging helpers:

- `critical_register_write.zeek` flags writes to `0x07EC` and `0x07ED`.
- `modbus_flood_detection.zeek` counts requests per source IP and logs when a
  source reaches the configured threshold.
- `missing_response_detection.zeek` compares request and response counts per
  slave at shutdown and reports gaps.
- `unsolicited_response_detection.zeek` reports slaves that emit more responses
  than requests.
- `write_detection.zeek` records multi-write activity.
- `register_request_response.zeek` correlates register requests and register
  responses.
- `register_multiple_write.zeek` enables the multi-write analyzer.
- `register_response.zeek` enables the request and response analyzers.

The remaining scripts in the directory are debugging and correlation aids used to
trace parser behavior during development.

## Repository Layout

| Path | Purpose |
| --- | --- |
| `modbus_rtu_logging.zeek` | Core structured log stream for Modbus RTU telemetry |
| `modbus_rules/` | Detection rules, analyzer registration, and debugging scripts |
| `demo_all.zeek` | Exhaustive event demo covering request, response, diagnostic, mask-write, and FIFO callbacks |
| `print_function_code.zeek` | Minimal function-code logger |
| `test_*.zeek` | Script-level smoke tests for the RTU event surface |
| `test_pcaps/` | Generated pcaps, log fixtures, and attack scenario artifacts |
| `generate_*.py` | Scapy-based traffic generators for repeatable test inputs |
| `make_pcap.py` | Small helper for generating a simple Modbus RTU sample capture |

## Real-World Security Model

This repository is not only a parser exercise. It also captures abuse patterns and
vulnerabilities observed in a realistic industrial control environment:

- unsafe writes to critical registers
- missing request/response completion
- unsolicited or out-of-band responses
- bursty request behavior that resembles flooding or brute-force probing

Those conditions are encoded as Zeek policies so the same deployment can both
observe protocol semantics and flag suspicious behavior.

## Working With The Scripts

Load the analyzer registration and policy scripts in the Zeek scripts path, then
run against a capture or live traffic:

```zeek
@load ./modbus_rtu_logging
@load ./modbus_rules/register_response
@load ./modbus_rules/register_multiple_write
@load ./modbus_rules/write_detection
@load ./modbus_rules/critical_register_write
@load ./modbus_rules/modbus_flood_detection
@load ./modbus_rules/missing_response_detection
@load ./modbus_rules/unsolicited_response_detection
```

Example capture replay:

```bash
zeek -r test_pcaps/modbus_request_response.pcap demo_all.zeek
```

The `test_pcaps/` directory contains ready-made fixtures for request/response,
write, flood, missing-response, and unsolicited-response scenarios, along with
the logs produced by those runs.

## Generating Fixtures

The Python generators use Scapy to produce reproducible PCAPs. A typical workflow
is:

```bash
python3 -m pip install scapy
python3 generate_modbus_requests.py
python3 make_pcap.py
```

The resulting artifacts are intended for analyzer validation and for documenting
the exact traffic shapes that motivated the rule set.

## Notes

- The analyzer registration in this repository is intentionally scoped to the
  TCP/5020 deployment used by the project.
- The detection rules are heuristic and should be tuned to the process and asset
  inventory of the target environment before production use.
- The log schema is designed to be stable enough for downstream correlation,
  but the repository keeps the implementation simple and inspectable.

## License

This repository follows the Zeek project licensing model. See `COPYING` for the
full text.

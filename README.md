# Zeek Modbus RTU Extension

This repository extends Zeek with a dedicated Modbus RTU analyzer, protocol-aware
logging, and a Modbus RTU security rule set for industrial traffic. The goal is to
parse Modbus RTU packets at the analyzer layer, expose structured Zeek events,
and keep all detection logic in Zeek scripts.

The implementation follows a strict separation of concerns:

1. `ModbusRTU.spicy` parses raw bytes into typed protocol records.
2. `ModbusRTU.evt` maps parsed records to Zeek events.
3. Zeek scripts consume those events, write logs, and implement detections.

```mermaid
flowchart LR
    A[Raw Modbus RTU bytes] --> B[ModbusRTU.spicy]
    B --> C[Frame / Response / Specialized records]
    C --> D[ModbusRTU.evt]
    D --> E[Zeek events]
    E --> F[Zeek scripts]
    F --> G[Logs and alerts]
```

## Chapter 3. Repository Structure

The repository is organized around the Zeek source tree, a dedicated Modbus RTU
analyzer, supporting scripts, and generated test artifacts.

| Path | Purpose |
| --- | --- |
| `src/analyzer/protocol/modbus_rtu/ModbusRTU.spicy` | Protocol parser written in Spicy |
| `src/analyzer/protocol/modbus_rtu/ModbusRTU.evt` | Event bindings from parsed records into Zeek |
| `src/analyzer/protocol/modbus_rtu/CMakeLists.txt` | Build configuration for the analyzer |
| `src/analyzer/protocol/CMakeLists.txt` | Includes the `modbus_rtu` analyzer in the Zeek build |
| `scripts/base/protocols/modbus/` | Upstream Modbus protocol support and constants |
| `modbus_rtu_logging.zeek` | Structured Modbus RTU telemetry stream |
| `modbus_rules/` | Detection scripts, registrations, and debugging helpers |
| `demo_all.zeek` | Exhaustive event demo for all RTU callbacks implemented here |
| `print_function_code.zeek` | Minimal request inspector used for quick validation |
| `test_*.zeek` | Event-level smoke tests for individual RTU callbacks |
| `generate_*.py` | Scapy-based fixture generators |
| `make_pcap.py` | Small helper for a simple Modbus RTU sample capture |
| `test_pcaps/` | Generated PCAPs and the corresponding output logs |
| `build/` | Local build tree used by Zeek/CMake |

### Important Analyzer Files

| File | Purpose |
| --- | --- |
| `ModbusRTU.spicy` | Parses packet payloads into protocol fields and sub-records |
| `ModbusRTU.evt` | Turns parsed records into Zeek events and typed callback data |
| `CMakeLists.txt` | Registers the analyzer with `spicy_add_analyzer` |
| `__load__.zeek` | Not present in this tree; loading is handled through the normal Zeek package and build flow |

## How The Analyzer Is Created

The analyzer is built as a native Zeek Spicy plugin inside `src/analyzer/protocol/modbus_rtu/`:

1. `ModbusRTU.spicy` declares the protocol grammar and record types.
2. `ModbusRTU.evt` binds those records to Zeek events such as request, response,
   exception, diagnostic, mask-write, device-identification, and FIFO callbacks.
3. `src/analyzer/protocol/modbus_rtu/CMakeLists.txt` registers the analyzer with
   `spicy_add_analyzer(NAME ModbusRTU SOURCES ModbusRTU.spicy ModbusRTU.evt)`.
4. `src/analyzer/protocol/CMakeLists.txt` includes the `modbus_rtu` subdirectory
   so the analyzer is built with Zeek.
5. Zeek scripts consume the emitted events to write logs and perform detection.

The parser should only parse packets. All detection logic belongs in Zeek scripts.

```mermaid
flowchart TB
    A[Edit Parser] --> B[Build]
    B --> C[Test Parser]
    C --> D[Generate PCAP]
    D --> E[Run Zeek]
    E --> F[Verify Event]
    F --> G[Verify Logs]
```

## Chapter 5. Understanding The Analyzer

The Modbus RTU path is intentionally layered so packet parsing stays separate from
security policy.

```mermaid
flowchart TB
    A[Raw Bytes] --> B[ModbusRTU.spicy]
    B --> C[Frame / Response]
    C --> D[ModbusRTU.evt]
    D --> E[Zeek Event]
    E --> F[Zeek Script]
    F --> G[Log / Alert]
```

In practice, the flow is:

1. A Modbus RTU packet arrives on the monitored TCP port.
2. `ModbusRTU.spicy` parses the payload into the appropriate record type.
3. `ModbusRTU.evt` emits a strongly typed Zeek event.
4. Zeek scripts receive the event and decide whether to log, correlate, or alert.

This design keeps the parser deterministic and reusable. It also makes the security
logic reviewable, because detection rules stay in `.zeek` files instead of being
embedded in the analyzer.

## Supported Modbus RTU Function Codes

The RTU analyzer in this repository explicitly supports the following protocol
surfaces and function-code families.

| Function Code | Meaning | RTU Coverage |
| --- | --- | --- |
| `0x01` | Read Coils | Parsed through `modbus_rtu_frame` |
| `0x02` | Read Discrete Inputs | Parsed through `modbus_rtu_frame` |
| `0x03` | Read Holding Registers | Parsed through `modbus_rtu_frame` and `modbus_rtu_register_response` |
| `0x04` | Read Input Registers | Parsed through `modbus_rtu_frame` and `modbus_rtu_register_response` |
| `0x05` | Write Single Coil | Parsed through `modbus_rtu_frame` and `modbus_rtu_write_response` |
| `0x06` | Write Single Register | Parsed through `modbus_rtu_frame` and `modbus_rtu_write_response` |
| `0x08` | Diagnostics | Parsed through `modbus_rtu_diagnostic_request` and `modbus_rtu_diagnostic_response` |
| `0x0F` | Write Multiple Coils | Parsed through `modbus_rtu_multiple_write` and `modbus_rtu_write_response` |
| `0x10` | Write Multiple Registers | Parsed through `modbus_rtu_multiple_write` and `modbus_rtu_write_response` |
| `0x16` | Mask Write Register | Parsed through `modbus_rtu_mask_write_request` and `modbus_rtu_mask_write_response` |
| `0x18` | Read FIFO Queue | Parsed through `modbus_rtu_fifo_request` and `modbus_rtu_fifo_response` |
| `0x2B` | Encapsulated Interface Transport / Device Identification | Parsed through `modbus_rtu_device_identification_request` and `modbus_rtu_device_identification_response` |
| `0x80`-style responses | Exception responses | Parsed through `modbus_rtu_exception` |

The broader Zeek Modbus constants also include other standard and vendor-specific
codes, but the RTU extension in this repository focuses on the functions above.

## What Each Analyzer Record Means

`ModbusRTU.spicy` defines the record types that match the on-the-wire structure:

| Record | Purpose |
| --- | --- |
| `Frame` | Generic request frame with slave, function, register, quantity, and CRC |
| `Response` | Generic response payload |
| `ExceptionResponse` | Exception response with exception code |
| `WriteMultipleRequest` | Multi-write request payload for coils/registers |
| `RegisterResponse` | Register-bearing response with vector conversion |
| `WriteResponse` | Acknowledgement for single- and multi-write operations |
| `DiagnosticRequest` / `DiagnosticResponse` | Diagnostic subfunction and data payloads |
| `MaskWriteRequest` / `MaskWriteResponse` | Mask-write address, and-mask, or-mask fields |
| `DeviceIdentificationRequest` / `DeviceIdentificationResponse` | Encapsulated interface transport and device identification objects |
| `FIFORequest` / `FIFOResponse` | FIFO queue request and response payloads |

## What The Zeek Scripts Do

`modbus_rtu_logging.zeek` creates the primary `ModbusRTU::LOG` stream. It writes
the parsed telemetry with fields such as timestamp, connection ID, slave address,
function code, operation label, register range, quantities, byte counts, exception
codes, and register vectors.

The `modbus_rules/` directory contains operational detections and development aids:

- `critical_register_write.zeek` flags writes to `0x07EC` and `0x07ED`.
- `modbus_flood_detection.zeek` counts requests per source IP and raises a log
  entry when a threshold is reached.
- `missing_response_detection.zeek` compares request and response counts per
  slave at shutdown.
- `unsolicited_response_detection.zeek` identifies slaves that respond more than
  they were queried.
- `write_detection.zeek` records multi-write behavior.
- `register_request_response.zeek` correlates requests with register responses.
- `register_response.zeek` and `register_multiple_write.zeek` register the needed
  analyzers for those flows.
- The remaining `debug_*.zeek` scripts are instrumentation helpers used while
  validating parser behavior and event payloads.

This is the key design point of the repository: the parser parses packets, while
the Zeek layer decides what is suspicious.

## Build, Test, and Run Workflow

```mermaid
flowchart TB
    A[Edit Parser] --> B[Build]
    B --> C[Test Parser]
    C --> D[Generate PCAP]
    D --> E[Run Zeek]
    E --> F[Verify Event]
    F --> G[Verify Logs]
```

### 1. Edit Parser

Update `ModbusRTU.spicy` or `ModbusRTU.evt` when the protocol grammar or event
mapping changes.

### 2. Build

The analyzer is compiled through the Zeek CMake build. The repository’s `build/`
directory is the local build tree.

### 3. Test Parser

Run the relevant `test_*.zeek` scripts to validate the event surface and parsing
behavior.

### 4. Generate PCAP

Use the Scapy generators in `generate_*.py` or `make_pcap.py` to create repeatable
captures.

### 5. Run Zeek

Replay the PCAP with Zeek and load the relevant scripts.

### 6. Verify Event

Confirm the expected Zeek events are emitted for requests, responses,
diagnostics, device identification, and FIFO traffic.

### 7. Verify Logs

Inspect the generated logs to ensure the parser output and detection output match
the traffic scenario.

Example replay:

```bash
zeek -r test_pcaps/modbus_request_response.pcap demo_all.zeek
```

## Repository Content Map

| Area | Examples |
| --- | --- |
| Parser implementation | `src/analyzer/protocol/modbus_rtu/ModbusRTU.spicy`, `ModbusRTU.evt` |
| Build integration | `src/analyzer/protocol/modbus_rtu/CMakeLists.txt`, `src/analyzer/protocol/CMakeLists.txt` |
| Protocol scripting | `modbus_rtu_logging.zeek`, `modbus_rules/*.zeek` |
| Event demos | `demo_all.zeek`, `print_function_code.zeek` |
| Scenario tests | `test_modbus_rtu.zeek`, `test_modbus_response.zeek`, `test_modbus_register_response.zeek`, `test_write_response.zeek` |
| Generator scripts | `generate_modbus_requests.py`, `generate_modbus_write_pcap.py`, `generate_flood_attack_pcap.py`, `generate_missing_response_attack.py`, `generate_unsolicited_response_attack.py` |
| Fixtures | `test_pcaps/*.pcap`, `test_pcaps/*.log` |
| Documentation | `README.md`, `README` |

## Real-World Security Model

The rule set in this repository came from working with Modbus RTU in a realistic
industrial architecture. The scripts are designed to surface behavior that is
relevant to field deployments, including:

- critical register manipulation
- missing request/response completion
- unsolicited responses
- request bursts that may indicate flooding or brute-force probing

The intent is to keep these conditions visible without mixing detection logic into
the parser itself.

## How The Project Was Created

This repository was assembled by extending Zeek with a parallel Modbus RTU
analyzer rather than rewriting the upstream Modbus stack:

1. A new Spicy analyzer was added under `src/analyzer/protocol/modbus_rtu/`.
2. The analyzer was described in `ModbusRTU.spicy` with explicit records for each
   RTU message family.
3. `ModbusRTU.evt` bound parser results to Zeek callbacks.
4. CMake integration was added so the analyzer is compiled with the rest of Zeek.
5. The runtime policy and logging logic were implemented as Zeek scripts.
6. Scapy-based generators were written to produce PCAPs that exercise the parser
   and the detection logic.
7. Test scripts and fixture logs were added to validate request, response,
   exception, and anomaly scenarios.

## Working With The Scripts

Load the analyzer registration and policy scripts, then replay a capture or run
the monitoring stack against live traffic.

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

The `test_pcaps/` directory includes ready-made captures and logs for:

- request/response parsing
- register response handling
- write response handling
- diagnostic request and response handling
- device identification request and response handling
- FIFO request and response handling
- critical register write detection
- flood detection
- missing-response detection
- unsolicited-response detection

## Notes

- The analyzer registration in this repository is scoped to the TCP/5020 model
  used by the project.
- The parser should only parse packets. Detection must remain in Zeek scripts.
- The detection rules are intentionally transparent and easy to tune for a target
  plant, lab, or testbed.
- `README` is a symlink to `README.md`, so editing the Markdown file updates both
  entrypoints.

## License

This repository follows the Zeek project licensing model. See `COPYING` for the
full text.

# LiteSpeedTest

## Overview

LiteSpeedTest is a command-line tool for batch testing proxy/server
configurations.

KDCN37K uses LiteSpeedTest as an experimental network/proxy testing
utility inside the CyberLab Network environment.

Package:

    litespeedtest

Installed executable:

    lite

Current verified version:

    LiteSpeedTest v0.15.0 android arm64

Architecture:

    ARM64

Runtime:

    Go

## Package Information

Check the installed package:

    pkg show litespeedtest

Expected package information includes:

    Package: litespeedtest
    Version: 0.15.0-3

Package source:

    Termux main repository

Project:

    https://github.com/xxf098/LiteSpeedTest

## Verification

Verify the executable:

    command -v lite

Expected:

    /data/data/com.termux/files/usr/bin/lite

Verify the installed version:

    lite -v

Verified KDCN37K result:

    LiteSpeedTest v0.15.0 android arm64 with go1.25.0 unknown time

## Command Structure

Basic command:

    lite [options]

Display help:

    lite --help

Display version:

    lite -v

## Available Options

The currently installed version reports:

    -config string
        command line options

    -grpc
        start grpc server

    -p int
        set port (default 8090)

    -ping int
        retry times to ping link on startup (default 2)

    -test string
        test from command line with subscription link or file

    -v
        show current version of clash

## Option Reference

### -config

Specifies a configuration input.

Example:

    lite -config <configuration>

The exact configuration format should be confirmed with the
version-specific documentation before use.

### -grpc

Starts the gRPC server mode.

Example:

    lite -grpc

Do not expose the service to an untrusted network without first
understanding its listening configuration and access controls.

### -p

Sets the listening port.

Default:

    8090

Example:

    lite -p 8090

Only use ports that are available and appropriate for the local lab.

### -ping

Controls the number of ping retries performed when testing.

Default:

    2

Example:

    lite -ping 3

### -test

Runs a test using a subscription link or file.

Example:

    lite -test <authorized-test-input>

Only use configuration files, subscriptions, or servers that you
own or are explicitly authorized to test.

Do not place private credentials, tokens, or sensitive subscription
URLs in public documentation or Git repositories.

### -v

Displays the installed version.

Example:

    lite -v

## KDCN37K Usage Model

LiteSpeedTest belongs under:

    KDCN37K/
    └── CyberLab/
        └── Network/

Its role is:

    Network / Proxy Testing
            ↓
    Controlled Experiments
            ↓
    Measure Results
            ↓
    Document Findings

It is NOT treated as a general-purpose Internet speed-test utility.

## Safe Lab Workflow

Before testing:

    1. Identify the target/configuration.
    2. Confirm authorization.
    3. Inspect the input.
    4. Run the smallest appropriate test.
    5. Record the result.
    6. Remove sensitive information from reports.
    7. Document the outcome.

## Verification Checklist

    [ ] Package installed
    [ ] Executable found
    [ ] Version verified
    [ ] Help output inspected
    [ ] Test input authorized
    [ ] Test completed
    [ ] Result documented

## Current Status

Installation:

    VERIFIED

Executable:

    VERIFIED

Version:

    VERIFIED

Operational testing:

    NOT YET DOCUMENTED

## Notes

LiteSpeedTest is a specialized proxy/server batch-testing utility.
Its presence in KDCN37K does not mean that every available protocol
or configuration should be used.

Use the installed program's --help output and project documentation
as the authoritative reference for version-specific behavior.

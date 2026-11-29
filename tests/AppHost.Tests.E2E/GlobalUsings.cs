// =======================================================
// Copyright (c) 2026. All rights reserved.
// File Name :     GlobalUsings.cs
// Company :       mpaulosky
// Author :        Matthew Paulosky
// Solution Name : IssueManager
// Project Name :  AppHost.Tests.E2E
// =======================================================

global using System.Diagnostics.CodeAnalysis;

global using AppHost.Tests.E2E.Fixtures;
global using AppHost.Tests.E2E.Helpers;

global using Aspire.Hosting;
global using Aspire.Hosting.ApplicationModel;
global using Aspire.Hosting.Dotnet;
global using Aspire.Hosting.Testing;

global using FluentAssertions;

global using Microsoft.AspNetCore.Builder;
global using Microsoft.Extensions.DependencyInjection;
global using Microsoft.Extensions.Diagnostics.HealthChecks;
global using Microsoft.Extensions.Hosting;
global using Microsoft.Playwright;

global using OpenTelemetry.Metrics;
global using OpenTelemetry.Trace;

global using ServiceDefaults;

global using Xunit;
global using Xunit.Sdk;

global using static Shared.Constants.Constants;

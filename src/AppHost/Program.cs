// =======================================================
// Copyright (c) 2026. All rights reserved.
// File Name :     Program.cs
// Company :       mpaulosky
// Author :        Matthew Paulosky
// Solution Name : IssueManager
// Project Name :  AppHost
// =======================================================
using AppHost;

var builder = DistributedApplication.CreateBuilder(args);

// Register the Atlas URI as an external connection string — no container, no health check churn.
// Set the Atlas URI in user secrets: ConnectionStrings:{databaseName}
// The resource name matches databaseName so referencing projects receive
// ConnectionStrings:{databaseName} = <Atlas URI>, which aligns with what the API reads.
var database = builder.AddConnectionString(DatabaseName);

// Configure resources
var redisCache = builder.AddRedisServices();
//var mongoDb = builder.AddMongoDbServices();

// Api and Web are named by paths relative to this project's folder: keep them in step with AppHost.csproj's
// ProjectReferences, which build Api and Web before the AppHost.
var api = builder
		.AddDotnetProject(ApiService, "../Api/Api.csproj")
		.WithExternalHttpEndpoints()
		.WithReference(database); // Atlas URI connection string;

// Web project with health check and resource dependencies.
builder.AddDotnetProject(Website, "../Web/Web.csproj")
		.WithExternalHttpEndpoints()
		.WithHttpHealthCheck("/health")
		.WithReference(redisCache).WaitFor(redisCache)
		.WithReference(api).WaitFor(api);

builder.Build().Run();

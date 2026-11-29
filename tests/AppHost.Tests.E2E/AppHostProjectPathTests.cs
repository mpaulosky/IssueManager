// ============================================
// Copyright (c) 2026. All rights reserved.
// File Name :     AppHostProjectPathTests.cs
// Company :       mpaulosky
// Author :        Matthew Paulosky
// Solution Name : IssueManager
// Project Name :  AppHost.Tests.E2E
// =============================================

namespace AppHost.Tests.E2E;

/// <summary>
/// Checks that the API and web resources start the Api and Web projects. AppHost names them by path
/// (AddDotnetProject), which the compiler doesn't check as it did Projects.Api and Projects.Web.
/// </summary>
/// <remarks>
/// Each test builds the model itself, without starting it, so it needs no Docker. It doesn't use
/// DistributedApplicationFixture, which turns any failure to build into a skip, so a wrong path fails here.
/// </remarks>
[ExcludeFromCodeCoverage]
public class AppHostProjectPathTests
{
	[Theory]
	[InlineData(ApiService, "Api")]
	[InlineData(Website, "Web")]
	public async Task AppHost_ProjectResource_StartsItsProject(string resourceName, string projectName)
	{
		// Arrange
		CancellationToken cancellationToken = TestContext.Current.CancellationToken;
		string expectedProject = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "..", "..", "..", "..",
			"src", projectName, $"{projectName}.csproj"));

		// Act
		await using IDistributedApplicationTestingBuilder builder =
			await DistributedApplicationTestingBuilder.CreateAsync<Projects.AppHost>(cancellationToken);
		IResource resource = builder.Resources.Single(r => r.Name == resourceName);

		// Assert
		resource.Should().BeOfType<DotnetProjectResource>();
		File.Exists(expectedProject).Should().BeTrue();
		Path.GetFullPath(resource.Annotations.OfType<IProjectMetadata>().Single().ProjectPath).Should().Be(expectedProject);
	}
}

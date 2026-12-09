var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/health", () => Results.Ok(new { status = "healthy", service = "fuchka-api" }));
app.MapGet("/api/health", () => Results.Ok(new { status = "healthy", service = "fuchka-api" }));
app.MapGet("/api/orders", () => Results.Ok(new[] { new { id = 1, item = "Jhal-Tetul Fuchka", quantity = 2 } }));
app.Run();

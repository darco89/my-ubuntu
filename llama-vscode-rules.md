# Compiling & Launching
- Do not launch/run the application unless asked.
- Use lightweight builds/checks for verification when needed:
  - .NET: `dotnet build --no-restore`
  - Java: `javac -d out <modified_files>` (ensure `out` exists, add `-cp` or use the project build tool if needed, and keep `out/` out of commits)
  - Godot: `godot --headless --check-only --script <path>`

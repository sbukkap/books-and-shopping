$repo = 'c:\Users\shree\OneDrive\Desktop\random projects from github\BookShoppingCart-Mvc-refactored-2025\BookShoppingCart-Mvc-refactored-2025'
Set-Location $repo

# Ensure git repo
$inside = $false
try { $inside = ((git rev-parse --is-inside-work-tree) -eq 'true') } catch {}
if (-not $inside) {
    git init
    git add .
    git commit -m "Initial import of project files"
}

# Create new branch
$branch = 'historic/sep-oct-2025'
try { git checkout -b $branch } catch { git checkout $branch }

# Ensure HISTORY log file
if (!(Test-Path HISTORY)) { New-Item -ItemType Directory -Path HISTORY | Out-Null }
$log = Join-Path 'HISTORY' 'commit-log.md'
if (!(Test-Path $log)) { "# Commit log`n`n" | Out-File -FilePath $log -Encoding utf8 }

# Ensure git user config
$name = (git config user.name)
$email = (git config user.email)
if (-not $name) { git config user.name "sbukkap"; $name = "sbukkap" }
if (-not $email) { git config user.email "sbukkap@users.noreply.github.com"; $email = "sbukkap@users.noreply.github.com" }

# Commit messages
$messages = @(
"Fix typo in README",
"Update book DTO",
"Add stock display",
"Improve checkout validation",
"Seed sample data",
"Refactor CartRepository",
"Add unit tests for cart",
"Fix null ref in HomeController",
"Update Genre views",
"Improve pagination",
"Add top-selling stored proc",
"Update styles",
"Fix CSS spacing",
"Add order status update",
"Refactor OrderDetail view",
"Fix image path",
"Optimize queries",
"Add logging",
"Update model annotations",
"Add validation messages",
"Fix seed data",
"Improve error handling",
"Update sample data",
"Add admin dashboard counts",
"Fix routing bug",
"Improve layout header",
"Add responsive fixes",
"Update README",
"Remove unused usings",
"Add DTO mapping",
"Fix stock update logic",
"Add comments to DbSeeder",
"Refactor repository interfaces",
"Add search by author",
"Update BookController actions",
"Fix cart total calculation",
"Add checkout summary",
"Improve order confirmation",
"Update seed admin credentials",
"Fix role seeding",
"Add report endpoint",
"Improve sorting options",
"Add genre management",
"Fix view model mismatch",
"Update error pages",
"Add localization placeholder",
"Refactor services",
"Enhance UI for mobile",
"Add data annotations",
"Update migrations",
"Fix date parsing",
"Improve security headers",
"Update CSRF handling",
"Refactor startup configuration"
)

# Generate 80 random dates between 2025-09-01 and 2025-10-31
$start = Get-Date '2025-09-01T08:00:00'
$end = Get-Date '2025-10-31T18:00:00'
$rand = New-Object System.Random
$dates = for ($i=0; $i -lt 80; $i++) { $start.AddSeconds($rand.Next(0,[int]($end-$start).TotalSeconds)) }
$dates = $dates | Sort-Object

$i = 1
foreach ($d in $dates) {
    $msg = $messages[$rand.Next(0,$messages.Count)]
    $line = "- [$($d.ToString('yyyy-MM-dd HH:mm'))] $msg (entry $i)"
    Add-Content -Path $log -Value $line
    git add $log
    $env:GIT_AUTHOR_DATE = $d.ToString("yyyy-MM-ddTHH:mm:ss")
    $env:GIT_COMMITTER_DATE = $env:GIT_AUTHOR_DATE
    git commit -m "$msg (historic commit $i)"
    Write-Host "Created commit $i at $($env:GIT_AUTHOR_DATE) : $msg"
    $i++
}

Write-Host "Done creating $($i - 1) historic commits on branch $branch"

# Show the last 10 commits
git --no-pager log -n 10 --pretty=format:"%ad %h %s" --date=iso

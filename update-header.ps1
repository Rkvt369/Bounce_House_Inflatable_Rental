$directory = ".\"
$htmlFiles = Get-ChildItem -Path $directory -Filter *.html -Recurse

foreach ($file in $htmlFiles) {
    $content = [System.IO.File]::ReadAllText($file.FullName)
    $originalContent = $content

    # 1. Redesign desktop logo
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<a href="index\.html" class="navbar-brand">\s*<i class="bi bi-balloon-fill text-primary"></i> <span class="text-primary">Bounce</span> <span class="text-main">Elite</span>\s*</a>',
        '<a href="index.html" class="navbar-brand d-flex align-items-center gap-2 text-decoration-none">
                <div class="bg-primary text-white rounded d-flex align-items-center justify-content-center" style="width: 38px; height: 38px;">
                    <i class="bi bi-balloon-heart-fill fs-5"></i>
                </div>
                <span class="fs-4 fw-bold text-main" style="letter-spacing: -0.5px;">Bounce<span class="text-primary">Elite</span></span>
            </a>'
    )

    # 2. Redesign mobile logo
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<h5 class="offcanvas-title text-primary"><i class="bi bi-balloon-fill"></i> BounceElite</h5>',
        '<h5 class="offcanvas-title fw-bold text-main d-flex align-items-center gap-2">
            <div class="bg-primary text-white rounded d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">
                <i class="bi bi-balloon-heart-fill fs-6"></i>
            </div>
            Bounce<span class="text-primary">Elite</span>
        </h5>'
    )

    # 3. Add Login button to desktop header actions
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<button class="rtl-toggle btn btn-sm btn-outline-secondary" aria-label="Toggle RTL">RTL</button>\s*<a href="signup\.html" class="btn-premium btn-sm">Sign Up</a>',
        '<button class="rtl-toggle btn btn-sm btn-outline-secondary" aria-label="Toggle RTL">RTL</button>
                <a href="login.html" class="btn btn-outline-primary btn-sm ms-2 fw-medium">Login</a>
                <a href="signup.html" class="btn-premium btn-sm ms-2 fw-medium">Sign Up</a>'
    )

    # 4. Add Login button to mobile menu
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<div class="d-flex flex-column gap-3">\s*<a href="signup\.html" class="btn-premium w-100 text-center">Sign Up</a>\s*</div>',
        '<div class="d-flex flex-column gap-3">
                <a href="login.html" class="btn btn-outline-primary w-100 text-center fw-medium">Login</a>
                <a href="signup.html" class="btn-premium w-100 text-center fw-medium">Sign Up</a>
            </div>'
    )

    # 5. Update RTL button to use icon (Desktop)
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<button class="rtl-toggle btn btn-sm btn-outline-secondary" aria-label="Toggle RTL">RTL</button>',
        '<button class="rtl-toggle btn btn-sm btn-outline-secondary" aria-label="Toggle RTL" title="Toggle RTL"><i class="bi bi-arrow-left-right"></i></button>'
    )

    # 6. Update RTL button to use icon (Login/Signup pages)
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<button class="rtl-toggle btn btn-sm p-0 m-0 fw-bold d-flex align-items-center justify-content-center">RTL</button>',
        '<button class="rtl-toggle btn btn-sm p-0 m-0 fw-bold d-flex align-items-center justify-content-center" title="Toggle RTL"><i class="bi bi-arrow-left-right"></i></button>'
    )

    # 7. Update RTL button to use icon (Mobile Menu)
    $content = [System.Text.RegularExpressions.Regex]::Replace(
        $content,
        '<button class="rtl-toggle btn btn-outline-secondary w-100">Toggle RTL</button>',
        '<button class="rtl-toggle btn btn-outline-secondary w-100"><i class="bi bi-arrow-left-right me-2"></i>Toggle RTL</button>'
    )

    if ($content -ne $originalContent) {
        [System.IO.File]::WriteAllText($file.FullName, $content)
        Write-Host "Updated: $($file.FullName)"
    }
}

Write-Host "Done."

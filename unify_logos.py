import os
import re

html_files = [f for f in os.listdir('.') if f.endswith('.html')]

universal_logo = '''<a href="index.html" class="navbar-brand d-flex align-items-center gap-2 text-decoration-none">
    <div class="bg-primary text-white rounded d-flex align-items-center justify-content-center" style="width: 38px; height: 38px; flex-shrink: 0;">
        <i class="bi bi-balloon-heart-fill fs-5"></i>
    </div>
    <span class="fs-4 fw-bold text-main" style="letter-spacing: -0.5px;">Bounce<span class="text-primary">Elite</span></span>
</a>'''

for file in html_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()

    original = content

    # 1. Old plain text anchor logo
    content = re.sub(
        r'<a[^>]*href="index\.html"[^>]*>\s*<i class="bi bi-balloon-fill text-primary"><\/i> <span class="text-primary">Bounce<\/span> <span class="text-main">Elite<\/span>\s*<\/a>',
        universal_logo,
        content
    )

    # 2. Old mobile h5 logo
    content = re.sub(
        r'<h5 class="offcanvas-title text-primary"><i class="bi bi-balloon-fill"><\/i> BounceElite<\/h5>',
        universal_logo,
        content
    )

    # 3. Alternate Home 1 mobile h5 logo (32px)
    content = re.sub(
        r'<h5 class="offcanvas-title fw-bold text-main d-flex align-items-center gap-2">\s*<div class="bg-primary text-white rounded d-flex align-items-center justify-content-center" style="width: 32px; height: 32px;">\s*<i class="bi bi-balloon-heart-fill fs-6"><\/i>\s*<\/div>\s*Bounce<span class="text-primary">Elite<\/span>\s*<\/h5>',
        universal_logo,
        content
    )

    if content != original:
        with open(file, 'w', encoding='utf-8') as f:
            f.write(content)
        print(f"Updated {file}")

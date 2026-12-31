Describe 'Update-PSFModuleManifest with a relative path' {
	BeforeEach {
		$path = '.\Sample Module.psd1'
		"@{ RootModule = 'Sample.psm1'; ModuleVersion = '1.0.0' }" | Set-Content -Path "$TestDrive\Sample Module.psd1"
		Push-Location -LiteralPath $TestDrive
	}

	AfterEach {
		Pop-Location
	}

	It 'updates the manifest in the current PowerShell location' {
		Update-PSFModuleManifest -Path $path -ModuleVersion 2.0.0 -ErrorAction Stop

		$manifest = Import-PowerShellDataFile -Path $path
		$manifest.RootModule | Should -Be 'Sample.psm1'
		$manifest.ModuleVersion | Should -Be '2.0.0'
	}

	It 'returns the updated manifest without writing it when using PassThru' {
		$result = Update-PSFModuleManifest -Path $path -ModuleVersion 2.0.0 -PassThru -ErrorAction Stop

		$result | Should -Match "ModuleVersion\s*=\s*'2\.0\.0'"
		(Import-PowerShellDataFile -Path $path).ModuleVersion | Should -Be '1.0.0'
	}
}

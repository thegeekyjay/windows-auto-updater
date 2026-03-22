using module Pester

Describe 'Windows Auto Updater - FullUpdate.ps1' {
    Context 'Script Validation' {
        It 'Main script file exists' {
            Test-Path "./FullUpdate.ps1" | Should -BeTrue
        }
        
        It 'Script contains proper help documentation' {
            (Get-Help ./FullUpdate.ps1 -ErrorAction SilentlyContinue).Synopsis | Should -Match 'Automated Windows update'
        }
        
        It 'Script has Force parameter' {
            (Get-Help ./FullUpdate.ps1).Parameters.Parameter.Name | Should -Contain 'Force'
        }
    }
    
    Context 'README Documentation' {
        It 'README.md exists' {
            Test-Path "./README.md" | Should -BeTrue
        }
        
        It 'README documents current version' {
            (Get-Content ./README.md | Select-String 'v1.1' | Measure-Object).Count | Should -BeGreaterThan 0
        }
    }
}

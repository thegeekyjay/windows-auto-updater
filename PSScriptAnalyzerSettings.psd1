@{
    # Include all rules except those explicitly disabled
    IncludeRules = @(
        'PSAvoidUsingPlainTextForPassword',
        'PSUseDeclaredVarsMoreThanAssignments',
        'PSAvoidGlobalVars'
    )

    # Disable noisy rules for scripting projects
    ExcludeRules = @(
        'PSAvoidUsingConvertToSecureStringWithPlainText'
    )

    # Define severity levels for specific rules
    Rules = @{
        PSAvoidUsingPlainTextForPassword = @{
            Severity = 'Error'
        }
        PSUseDeclaredVarsMoreThanAssignments = @{
            Severity = 'Warning'
        }
    }
}

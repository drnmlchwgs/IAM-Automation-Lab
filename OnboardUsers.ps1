# PROJECT: Enterprise Identity Automator
# PURPOSE: Automate user creation and 'Least Privilege' group assignment

# 1. Load the employee list
$newHires = Import-Csv -Path ".\employees.csv"

Write-Host "`n--- INITIALIZING IDENTITY PROVISIONING SYSTEM ---" -ForegroundColor Blue

foreach ($person in $newHires) {
    # 2. Generate a professional username (e.g., dwiggins)
    $username = ($person.FirstName.Substring(0,1) + $person.LastName).ToLower()
    
    Write-Host "`nProcessing: $($person.FirstName) $($person.LastName)" -ForegroundColor Cyan
    
    # 3. Simulate Active Directory/Azure account creation
    Write-Host "   [SUCCESS] Created Identity Object: $username"
    
    # 4. Automate Security Group Assignment based on Department
    $securityGroup = "SG_" + $person.Department
    Write-Host "   [SUCCESS] Assigned to Group: $securityGroup" -ForegroundColor Green
    
    # 5. Security Logic: Check for elevated roles
    if ($person.Department -eq "Security") {
        Write-Host "   [ALERT] Flagging for MFA & Privileged Access Review" -ForegroundColor Yellow
    }
}

Write-Host "`n--- PROVISIONING COMPLETE: ALL SYSTEMS NOMINAL ---" -ForegroundColor Blue -BackgroundColor White
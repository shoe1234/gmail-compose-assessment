# Feature: Gmail Compose Email Functionality

## Background

Given the user is logged into Gmail
And the Gmail inbox page is displayed

---

## Scenario 1: Successfully send an email

Given the user is logged into Gmail
When the user clicks the Compose button
And enters a valid recipient email address
And enters "Incubyte" in the Subject field
And enters "QA test for Incubyte" in the email body
And clicks the Send button
Then the email should be sent successfully
And a confirmation message should be displayed

## Scenario 2: Open Compose Window

Given the user is logged into Gmail
When the user clicks the Compose button
Then the Compose email window should open successfully

## Scenario 3: Enter text in Subject field

Given the Compose window is open
When the user enters "Incubyte" in the Subject field
Then the text should be displayed correctly in the Subject field

## Scenario 4: Enter text in Email Body

Given the Compose window is open
When the user enters "QA test for Incubyte" in the email body
Then the text should be displayed correctly in the email body

## Scenario 5: Send email without subject

Given the Compose window is open
When the user enters a valid recipient email address
And leaves the Subject field blank
And enters text in the email body
And clicks the Send button
Then a missing subject warning should be displayed
When the user selects "Send Anyway"
Then the email should be sent successfully

## Scenario 6: Send email to multiple recipients

Given the Compose window is open
When the user enters multiple valid recipient email addresses
And enters "Incubyte" in the Subject field
And enters "QA test for Incubyte" in the email body
And clicks the Send button
Then the email should be sent successfully to all recipients

## Scenario 7: Auto-save draft email

Given the Compose window is open
When the user enters recipient, subject, and body details
And closes the Compose window without sending
Then the email should be automatically saved in Drafts

## Scenario 8: Verify Send button activation

Given the Compose window is open
When the user enters a valid recipient email address
Then the Send button should become enabled

## Scenario 9: Invalid email address validation

Given the Compose window is open
When the user enters "abc@" in the recipient field
And enters subject and body details
And clicks the Send button
Then an invalid email address error message should be displayed
And the email should not be sent

## Scenario 10: Send email without recipient

Given the Compose window is open
When the user leaves the recipient field blank
And enters subject and body details
And clicks the Send button
Then a validation error message should be displayed
And the email should not be sent

## Scenario 11: Send email with empty subject and body

Given the Compose window is open
When the user enters a valid recipient email address
And leaves the Subject field blank
And leaves the email body blank
And clicks the Send button
Then the system should display a warning message
Or handle the request according to Gmail's default behavior

## Scenario 12: Enter special characters in Subject field

Given the Compose window is open
When the user enters "@#$%^&*" in the Subject field
And enters valid recipient and body details
And clicks the Send button
Then the email should be sent successfully
And the special characters should be retained in the subject

## Scenario 13: Enter maximum length subject

Given the Compose window is open
When the user enters a subject containing more than 500 characters
And enters valid recipient and body details
And clicks the Send button
Then the application should handle the subject without crashing

## Scenario 14: Internet disconnection during send

Given the Compose window is open
And valid email details have been entered
When the internet connection is disconnected
And the user clicks the Send button
Then an appropriate error or queued message should be displayed
And the email content should not be lost

## Scenario 15: Close browser before sending

Given the user has entered recipient, subject, and body details
When the user closes the browser without sending the email
And logs back into Gmail
Then the email draft should be available in the Drafts folder

## Scenario 16: Recipient email with leading spaces

Given the Compose window is open
When the user enters " [test@gmail.com](mailto:test@gmail.com)" in the recipient field
And enters valid subject and body details
And clicks the Send button
Then the system should trim the spaces automatically
Or display a validation error message

## Scenario 17: Recipient email with invalid special characters

Given the Compose window is open
When the user enters "test@#gmail.com" in the recipient field
And clicks the Send button
Then a validation error message should be displayed
And the email should not be sent

## Scenario 18: Multiple clicks on Send button

Given valid email details have been entered
When the user clicks the Send button multiple times rapidly
Then only one email should be sent
And duplicate emails should not be created

## Scenario 19: Attachment exceeds size limit

Given the Compose window is open
When the user attaches a file exceeding Gmail's size limit
And clicks the Send button
Then an appropriate attachment size error message should be displayed
And the email should not be sent

## Scenario 20: Session timeout while composing email

Given the user is composing an email
When the Gmail session expires
And the user clicks the Send button
Then the user should be prompted to log in again
And the email draft should be preserved

## Scenario 21: HTML or JavaScript in email body

Given the Compose window is open
When the user enters "<script>alert('test')</script>" in the email body
And sends the email
Then the script should not execute
And the content should be handled securely

## Scenario 22: Subject contains only spaces

Given the Compose window is open
When the user enters only spaces in the Subject field
And clicks the Send button
Then the system should treat the Subject as blank
And display a missing subject warning

## Scenario 23: Invalid email address in CC field

Given the Compose window is open
When the user enters an invalid email address in the CC field
And clicks the Send button
Then a validation error message should be displayed
And the email should not be sent

## Scenario 24: Invalid email address in BCC field

Given the Compose window is open
When the user enters an invalid email address in the BCC field
And clicks the Send button
Then a validation error message should be displayed
And the email should not be sent

## Scenario 25: Browser refresh during composition

Given the user is composing an email
When the browser page is refreshed
Then the email content should be recovered
Or available in the Drafts folder

## Scenario 26: Invalid recipient domain

Given the Compose window is open
When the user enters an email address with an invalid domain
And clicks the Send button
Then a validation error should be displayed
And the email should not be sent

## Scenario 27: Recipient field exceeds maximum length

Given the Compose window is open
When the user enters an email address exceeding the maximum supported length
And clicks the Send button
Then the system should display a validation error
And should not crash

## Scenario 28: Unsupported attachment type

Given the Compose window is open
When the user attaches an unsupported or restricted file type
And clicks the Send button
Then the system should display an appropriate warning message
And prevent the email from being sent

## Scenario 29: Gmail service unavailable

Given valid email details have been entered
When Gmail service becomes unavailable
And the user clicks the Send button
Then an appropriate service error message should be displayed
And the email should be retained in Drafts or Outbox

## Scenario 30: Extremely large email body

Given the Compose window is open
When the user enters extremely large content in the email body
And clicks the Send button
Then the application should handle the content without crashing
And no data should be lost

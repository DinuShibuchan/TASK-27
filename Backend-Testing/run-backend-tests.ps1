$baseUrl = "https://restful-booker.herokuapp.com"

$testCases = @(
    @{
        Name = "1. Normal Booking"
        Payload = @{
            firstname = "Aarav"
            lastname = "Sharma"
            totalprice = 250
            depositpaid = $true
            bookingdates = @{
                checkin = "2026-12-20"
                checkout = "2026-12-25"
            }
            additionalneeds = "Breakfast"
        }
    },
    @{
        Name = "2. Negative Price (-100)"
        Payload = @{
            firstname = "Aarav"
            lastname = "Sharma"
            totalprice = -100
            depositpaid = $true
            bookingdates = @{
                checkin = "2026-12-20"
                checkout = "2026-12-25"
            }
            additionalneeds = "Breakfast"
        }
    },
    @{
        Name = "3. Checkout Before Check-in"
        Payload = @{
            firstname = "Aarav"
            lastname = "Sharma"
            totalprice = 250
            depositpaid = $true
            bookingdates = @{
                checkin = "2026-12-25"
                checkout = "2026-12-20"
            }
            additionalneeds = "Breakfast"
        }
    },
    @{
        Name = "4. Text Price ('abc')"
        Payload = @{
            firstname = "Aarav"
            lastname = "Sharma"
            totalprice = "abc"
            depositpaid = $true
            bookingdates = @{
                checkin = "2026-12-20"
                checkout = "2026-12-25"
            }
            additionalneeds = "Breakfast"
        }
    }
)

foreach ($tc in $testCases) {
    Write-Output "=================================================="
    Write-Output "TEST: $($tc.Name)"
    $jsonBody = $tc.Payload | ConvertTo-Json -Depth 5 -Compress
    Write-Output "REQUEST BODY: $jsonBody"

    try {
        $postResp = Invoke-WebRequest -Uri "$baseUrl/booking" -Method Post -ContentType "application/json" -Headers @{ "Accept" = "application/json" } -Body $jsonBody -UseBasicParsing
        Write-Output "POST STATUS: $($postResp.StatusCode) $($postResp.StatusDescription)"
        Write-Output "POST RESPONSE: $($postResp.Content)"

        $parsedPost = $postResp.Content | ConvertFrom-Json
        $bookingId = $parsedPost.bookingid

        if ($bookingId) {
            try {
                $getResp = Invoke-WebRequest -Uri "$baseUrl/booking/$bookingId" -Method Get -Headers @{ "Accept" = "application/json" } -UseBasicParsing
                Write-Output "GET /booking/$bookingId STATUS: $($getResp.StatusCode) $($getResp.StatusDescription)"
                Write-Output "GET RESPONSE: $($getResp.Content)"
            }
            catch {
                $errResp = $_.Exception.Response
                if ($errResp) {
                    $statusCode = [int]$errResp.StatusCode
                    $reader = New-Object System.IO.StreamReader($errResp.GetResponseStream())
                    $errBody = $reader.ReadToEnd()
                    Write-Output "GET /booking/$bookingId STATUS: $statusCode"
                    Write-Output "GET ERROR BODY: $errBody"
                } else {
                    Write-Output "GET ERROR: $($_.Exception.Message)"
                }
            }
        }
    }
    catch {
        $errResp = $_.Exception.Response
        if ($errResp) {
            $statusCode = [int]$errResp.StatusCode
            $reader = New-Object System.IO.StreamReader($errResp.GetResponseStream())
            $errBody = $reader.ReadToEnd()
            Write-Output "POST STATUS: $statusCode"
            Write-Output "POST ERROR BODY: $errBody"
        } else {
            Write-Output "POST ERROR: $($_.Exception.Message)"
        }
    }
}

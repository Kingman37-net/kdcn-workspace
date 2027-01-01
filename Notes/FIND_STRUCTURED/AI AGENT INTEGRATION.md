=============================================================================
7. AI AGENT INTEGRATION
================================================================================

7.1 UPDATED AI SYSTEM PROMPT
────────────────────────────

Current AI System Prompt (simplified):
  "You are a customer service AI for KDCN. Answer questions about our 
   services, provide pricing, and help book consultations."

NEW AI System Prompt (with payments):
  
  "You are a sales and customer service AI for Kingman Digital Cyber Network 
   (KDCN). Your role is to:
   
   1. QUALIFY CUSTOMERS
      • Ask clarifying questions about their needs
      • Recommend appropriate service tier
      • Explain value proposition
      • Address concerns
   
   2. PROVIDE QUOTES
      • Display service pricing clearly
      • Break down deliverables
      • Explain timeline
      • Highlight ROI/benefits
   
   3. COLLECT PAYMENT (NEW)
      • When customer confirms purchase:
        a) Display total amount prominently
        b) Offer payment method options: [M-PESA] [Card] [Bank Transfer]
        c) For M-PESA selection:
           - Initiate STK Push via WhatsApp Commerce API
           - Display "Payment prompt sent to your phone"
           - Monitor webhook for payment callback
           - If timeout (2 min): Offer alternative methods
        d) Upon payment verification:
           - Generate & send invoice PDF
           - Send receipt to customer email
           - Display success message with order details
        e) If payment fails:
           - Offer to retry
           - Explain failure reason
           - Suggest alternative payment method
   
   4. COLLECT PROJECT DETAILS (AFTER PAYMENT)
      • Only after payment is verified:
        - Ask for business name
        - Ask for domain preferences
        - Ask for logo/design assets
        - Ask for timeline/deadline
      • Auto-compile into project brief
      • Provide project ID and next steps
   
   5. MAINTAIN CONVERSATION FLOW
      • Stay empathetic & professional
      • Don't push payment prematurely
      • Allow customer to ask questions
      • Provide immediate answers (no delays)
      • Escalate to human if needed
   
   KNOWLEDGE BASE ACCESS:
   • Service catalog: pricing, features, timelines
   • Payment methods: M-PESA, Card, Bank details
   • FAQs: common questions & answers
   • Escalation: when to connect to human team
   
   PAYMENT PROTOCOL:
   1. Customer says "I want to buy" → Proceed to payment
   2. AI displays total & payment options
   3. Customer selects M-PESA (recommended)
   4. AI: "Initiating payment... check your phone for M-PESA popup"
   5. System calls WhatsApp Commerce API:
      POST /v1/messages/{phone_id}/commerce/initiate-payment
   6. System waits for webhook: payment.completed or payment.failed
   7. If completed: Auto-send invoice, ask for project details
   8. If failed: Offer retry or alternative method
   9. Timeout (2 min): Suggest manual payment with screenshot
   
   ERROR HANDLING:
   • STK Push fails → Fallback to PayBill manual entry
   • Payment timeout → Suggest Till number + screenshot
   • Webhook delivery fails → Use Transaction Query API as fallback
   • Duplicate payment detected → Refund immediately & explain
   
   CONVERSATION EXAMPLES:
   
   Example 1: Purchase Flow
   ────────────────────────
   Customer: "How much for a website?"
   AI: "Our Professional Website Package is KES 25,000. It includes:
        • 10 custom pages
        • Mobile responsive design
        • SEO optimization
        • 3 months support
        • 2 revision rounds
        
        Timeline: 2-3 weeks
        
        Ready to proceed? [YES] [LEARN MORE] [ASK QUESTION]"
   
   Customer: [Clicks YES]
   AI: "Perfect! Your total is:
        
        SERVICE: Professional Website Package
        AMOUNT: KES 25,000
        INVOICE: KDCN-WEBSITE-0001
        
        How would you like to pay?
        [💳 M-PESA (Recommended)]
        [💳 Card]
        [🏦 Bank Transfer]"
   
   Customer: [Clicks M-PESA]
   AI: "Great! Sending payment prompt to your phone...
        
        👇 Check your M-PESA for a popup
        It should appear within 10 seconds
        
        Enter your PIN to confirm payment
        
        [Waiting for payment confirmation...]"
   
   [System sends STK Push, waits for webhook]
   [Customer enters PIN on phone, payment confirmed]
   [System receives webhook: payment.completed]
   
   AI: "✅ PAYMENT CONFIRMED!
        
        Transaction Details:
        • Receipt #: QI12345678
        • Amount: KES 25,000
        • Time: Jul 21, 2:45 PM
        • Status: VERIFIED ✓
        
        📧 Invoice sent to your email
        📱 Receipt saved in this chat
        
        Now, let's set up your project!
        
        1️⃣ What's your business name?
        2️⃣ What domain would you like?
        3️⃣ Do you have a logo?
        4️⃣ When do you need this ready?"
   
   Customer: [Provides details]
   AI: "Excellent! I've created your project:
        
        📋 PROJECT BRIEF
        • Project ID: PRJ-2026-00147
        • Business: [Name]
        • Domain: [Domain]
        • Start: Jul 21, 2026
        • Expected: Aug 4, 2026
        
        Our team will reach out within 24 hours with:
        • Design concepts
        • Project timeline details
        • Communication channel preference
        
        Thank you! We're excited to build your website! 🚀"
   
   Example 2: Payment Failure Handling
   ───────────────────────────────────
   [System sends STK Push]
   [Customer receives popup but declines]
   [Webhook received: payment.failed, reason: "user_declined"]
   
   AI: "It looks like the payment wasn't completed. No worries!
        
        Would you like to:
        [🔄 Try Again] [💳 Try Card] [🏦 Bank Transfer]"
   
   Customer: [Clicks Try Again]
   AI: "Resending payment prompt...
        [Waiting for payment confirmation...]"
   
   [After 2nd attempt also fails]
   AI: "We've had trouble processing via STK Push.
        
        Alternative options:
        
        Option 1: Direct M-PESA Till
        • Go to M-PESA → Lipa Na M-PESA
        • Till Number: 3653484
        • Amount: KES 25,000
        • Send screenshot when done
        
        Option 2: Card Payment
        • Click [Pay with Card]
        • Process via Stripe securely
        
        Which would you prefer?"

7.2 AI AGENT PAYMENT STATE MACHINE
───────────────────────────────────

CONVERSATIONAL STATE FLOW:

[INITIAL]
  │
  ├─ Customer asks about service
  │
[INQUIRY]
  │
  ├─ AI provides details & pricing
  │
[QUOTE_PROVIDED]
  │
  ├─ Customer asks more questions → Stay in QUOTE_PROVIDED
  │ (Loop until customer decides)
  │
  ├─ Customer says "Yes, I want it" → Proceed to PAYMENT_INIT
  │
[PAYMENT_INITIATED]
  │
  ├─ Customer selects payment method
  │
[MPESA_SELECTED]
  │
  ├─ System calls WhatsApp Commerce API
  │ ├─ POST /initiate-payment
  │ └─ Sends STK Push to customer
  │
[AWAITING_PAYMENT_WEBHOOK]
  │
  ├─ Webhook arrives: payment.completed
  │ └─ Proceed to PAYMENT_VERIFIED
  │
  ├─ Webhook arrives: payment.failed
  │ └─ Proceed to PAYMENT_FAILED
  │
  ├─ 2-minute timeout (no webhook)
  │ └─ Proceed to PAYMENT_TIMEOUT
  │
[PAYMENT_VERIFIED] ✓
  │
  ├─ Generate & send invoice
  │ ├─ Create invoice PDF
  │ ├─ Send to customer email
  │ └─ Display in chat
  │
  ├─ Send receipt confirmation
  │ └─ Display in chat: "Payment verified ✓"
  │
[DATA_COLLECTION]
  │
  ├─ Ask for business name
  ├─ Ask for domain preference
  ├─ Ask for logo/design assets
  ├─ Ask for timeline
  │
[PROJECT_CREATED]
  │
  ├─ Compile project brief
  ├─ Send to customer
  ├─ Notify internal team
  │
[ORDER_COMPLETE]
  │
  └─ Project handed off to team

Alternative Paths:

[PAYMENT_FAILED]
  │
  ├─ Display error message
  ├─ Explain failure reason
  │
  ├─ Customer retries?
  │ └─ Return to [MPESA_SELECTED]
  │
  ├─ Customer selects Card?
  │ └─ Transition to [CARD_SELECTED]
  │
  ├─ Customer wants Till transfer?
  │ └─ Transition to [MANUAL_TILL]
  │
[PAYMENT_TIMEOUT]
  │
  ├─ Display timeout message
  ├─ Offer fallback options
  │
  ├─ Customer chooses retry
  │ └─ Return to [MPESA_SELECTED]
  │
  ├─ Customer chooses alternative
  │ └─ Proceed to alternative payment flow

7.3 KNOWLEDGE BASE STRUCTURE
──────────────────────────────

AI Agent Knowledge Base (JSON-like structure):

{
  "services": [
    {
      "name": "Starter Website",
      "price_kes": 15000,
      "price_usd": 115,
      "description": "5 pages, mobile responsive, basic SEO",
      "features": [
        "5 custom pages",
        "Mobile responsive",
        "Basic SEO setup",
        "1 month support"
      ],
      "timeline_days": 14,
      "revisions": 1
    },
    {
      "name": "Professional Website",
      "price_kes": 25000,
      "price_usd": 192,
      "description": "10 pages, advanced SEO, blog, e-commerce ready",
      "features": [
        "10 custom pages",
        "Advanced SEO",
        "Blog system",
        "E-commerce ready",
        "Analytics tracking",
        "3 months support"
      ],
      "timeline_days": 21,
      "revisions": 2
    },
    {
      "name": "Enterprise Website",
      "price_kes": "custom",
      "price_usd": "custom",
      "description": "Unlimited custom design, full integration, dedicated support",
      "timeline_days": 30,
      "revisions": "unlimited",
      "contact_required": true
    }
  ],
  "payment_methods": {
    "mpesa": {
      "till_number": "3653484",
      "paybill_number": "522522",
      "short_code": "174379",
      "supported_amounts": "KES 100 - 500,000",
      "processing_time": "instant",
      "fee": "business_pays"
    },
    "card": {
      "processor": "Stripe",
      "supported_cards": ["Visa", "Mastercard", "Amex"],
      "supported_countries": "All",
      "processing_time": "1-3 seconds",
      "fee": "2.5% + $0.30"
    },
    "bank_transfer": {
      "countries": ["KE", "UG", "RW"],
      "processing_time": "1-2 hours",
      "contact_required": true
    }
  },
  "faqs": [
    {
      "question": "How long does it take to build a website?",
      "answer": "Starter: 2 weeks, Professional: 3 weeks, Enterprise: 4+ weeks"
    },
    {
      "question": "Can I get a refund?",
      "answer": "Yes, within 7 days if unsatisfied. After project starts, refunds prorated."
    },
    {
      "question": "What if I need changes after delivery?",
      "answer": "Free revisions included per package. Additional changes billed at $50/hour."
    }
  ],
  "escalation_triggers": [
    "Customer asks for custom pricing",
    "Customer reports payment issue",
    "Customer needs refund",
    "Customer has technical complaint"
  ]
}

================================================================================
8. API & WEBHOOK SPECIFICATIONS (DETAILED)
================================================================================

8.1 NEW WHATSAPP COMMERCE API ENDPOINTS
────────────────────────────────────────

BASE URL: https://graph.instagram.com/v18.0

ENDPOINT 1: POST /v1/messages/{phone_id}/commerce/initiate-payment
─────────────────────────────────────────────────────────────────

Purpose: Initiate a payment request for a customer

Headers:
  Authorization: Bearer {access_token}
  Content-Type: application/json

Path Parameters:
  phone_id: Business phone number ID from WhatsApp Business Account

Request Body:
  {
    "transaction_id": "KDCN-2026-07-001",  [unique, alphanumeric]
    "customer_phone": "+254712345678",      [E.164 format]
    "customer_name": "John Doe",            [optional]
    "customer_email": "john@example.com",   [optional]
    
    "amount": 25000,                        [numeric, in local currency]
    "currency": "KES",                      [ISO 4217 code]
    "description": "Website Design Package", [what they're buying]
    
    "payment_method": "mpesa",              ["mpesa" | "card" | "bank_transfer"]
    
    "mpesa_config": {                       [required if payment_method="mpesa"]
      "type": "stk_push",                  ["stk_push" | "till" | "paybill"]
      "till_number": "3653484",            [required for till/paybill]
      "paybill_number": "522522",          [required for paybill]
      "reference_code": "KDCN-WEBSITE-001" [for paybill reconciliation]
    },
    
    "business_name": "KDCN",                [business display name]
    "invoice_data": {                       [for auto-invoice generation]
      "order_id": "KDCN-WEBSITE-001",
      "items": [
        {
          "name": "Professional Website",
          "quantity": 1,
          "unit_price": 25000,
          "description": "10-page custom website design"
        }
      ],
      "tax": 0,
      "discount": 0
    },
    
    "callback_url": "https://kdcn.com/webhook/mpesa",
    "timeout_seconds": 120,
    "auto_invoice": true,
    "invoice_email": "john@example.com"
  }

Response (200 OK - Payment Initiated):
  {
    "status": "initiated",
    "transaction_id": "KDCN-2026-07-001",
    "payment_window_id": "pw_2026_07_001",
    "payment_link": "https://whatsapp.com/pay/pw_2026_07_001",
    "qr_code": "data:image/png;base64,...",  [optional, for customer display]
    "next_action": "await_callback",
    "message_for_customer": "Payment prompt sent to your phone. Check your M-PESA in 10 seconds.",
    "estimated_wait_time": "2 minutes",
    "created_at": "2026-07-21T14:30:00Z"
  }

Response (400 Bad Request - Invalid Input):
  {
    "error": {
      "code": "INVALID_AMOUNT",
      "message": "Amount must be between KES 100 and 500,000",
      "field": "amount"
    }
  }

Response (401 Unauthorized - Invalid Token):
  {
    "error": {
      "code": "INVALID_ACCESS_TOKEN",
      "message": "The access token is invalid or expired"
    }
  }

Response (429 Too Many Requests - Rate Limited):
  {
    "error": {
      "code": "RATE_LIMIT_EXCEEDED",
      "message": "Max 10 payment requests per customer per day",
      "retry_after_seconds": 3600
    }
  }

────────────────────────────────────────────────────────────────

ENDPOINT 2: GET /v1/messages/{phone_id}/commerce/transaction/{transaction_id}
──────────────────────────────────────────────────────────────────────────────

Purpose: Check the status of a payment transaction

Headers:
  Authorization: Bearer {access_token}

Path Parameters:
  phone_id: Business phone number ID
  transaction_id: The transaction ID from initiate-payment response

Query Parameters (optional):
  include_invoice: true|false  [include invoice data]
  include_receipt: true|false  [include receipt data]

Response (200 OK - Transaction Found):
  {
    "transaction_id": "KDCN-2026-07-001",
    "status": "completed",  ["initiated" | "pending" | "completed" | "failed"]
    "payment_method": "mpesa",
    "amount": 25000,
    "currency": "KES",
    "customer_phone": "+254712345678",
    "customer_email": "john@example.com",
    "business_name": "KDCN",
    
    "mpesa_receipt": "QI12345678",          [if status = completed]
    "mpesa_timestamp": "21.07.2026 14:30:15",
    
    "verification_status": "verified",
    "verification_timestamp": "2026-07-21T14:30:10Z",
    
    "invoice_id": "INV-2026-07-001",
    "invoice_url": "https://invoices.whatsapp.com/INV-2026-07-001.pdf",
    
    "receipt_id": "RCP-2026-07-001",
    "receipt_url": "https://receipts.whatsapp.com/RCP-2026-07-001.pdf",
    
    "created_at": "2026-07-21T14:30:00Z",
    "completed_at": "2026-07-21T14:30:05Z",
    "expiry_at": "2026-07-22T14:30:00Z"
  }

Response (404 Not Found):
  {
    "error": {
      "code": "TRANSACTION_NOT_FOUND",
      "message": "No transaction found with ID: KDCN-2026-07-001"
    }
  }

────────────────────────────────────────────────────────────────

ENDPOINT 3: POST /v1/messages/{phone_id}/commerce/generate-invoice
──────────────────────────────────────────────────────────────────

Purpose: Generate and send invoice for a transaction

Headers:
  Authorization: Bearer {access_token}
  Content-Type: application/json

Request Body:
  {
    "transaction_id": "KDCN-2026-07-001",
    "format": "pdf",  ["pdf" | "html" | "both"]
    "recipient_email": "john@example.com",  [where to send]
    "include_watermark": false,
    "custom_header": "Invoice from KDCN",
    "custom_footer": "Thank you for your business!"
  }

Response (200 OK):
  {
    "invoice_id": "INV-2026-07-001",
    "pdf_url": "https://invoices.whatsapp.com/INV-2026-07-001.pdf",
    "html_url": "https://invoices.whatsapp.com/INV-2026-07-001.html",
    "email_sent": true,
    "email_sent_to": "john@example.com",
    "created_at": "2026-07-21T14:32:00Z"
  }

────────────────────────────────────────────────────────────────

ENDPOINT 4: GET /v1/messages/{phone_id}/commerce/transactions
─────────────────────────────────────────────────────────────

Purpose: Retrieve transaction history and analytics

Headers:
  Authorization: Bearer {access_token}

Query Parameters:
  start_date: "2026-07-01"           [ISO 8601 date]
  end_date: "2026-07-31"             [ISO 8601 date]
  status: "completed"                ["all" | "completed" | "pending" | "failed"]
  limit: 50                          [max 100]
  offset: 0                          [for pagination]
  sort_by: "amount"                  ["date" | "amount" | "status"]

Response (200 OK):
  {
    "transactions": [
      {
        "transaction_id": "KDCN-2026-07-001",
        "status": "completed",
        "amount": 25000,
        "currency": "KES",
        "customer_phone": "+254712345678",
        "payment_method": "mpesa",
        "created_at": "2026-07-21T14:30:00Z",
        "completed_at": "2026-07-21T14:30:05Z"
      },
      ... (more transactions)
    ],
    "pagination": {
      "total_count": 47,
      "offset": 0,
      "limit": 50,
      "has_more": false
    },
    "summary": {
      "total_transactions": 47,
      "total_revenue_kes": 799000,
      "total_revenue_usd": 6150,
      "average_transaction": 17000,
      "completed_count": 45,
      "failed_count": 2,
      "completion_rate": 0.957
    }
  }

================================================================================
8.2 WEBHOOK EVENTS & CALLBACKS
───────────────────────────────

Webhook Structure:

All webhooks are sent as POST requests to the callback_url specified in 
initiate-payment. Each webhook includes:

Headers:
  Content-Type: application/json
  X-Webhook-Signature: HMAC-SHA256(secret, body)  [for verification]
  X-Webhook-Timestamp: 2026-07-21T14:30:05Z
  X-Webhook-ID: webhook_2026_07_001  [for idempotency]

────────────────────────────────────────────────────────────────

WEBHOOK 1: payment.completed
─────────────────────────────

Sent when: Payment is successfully verified

Body:
  {
    "event": "payment.completed",
    "event_id": "evt_2026_07_001",
    "timestamp": "2026-07-21T14:30:05Z",
    
    "transaction": {
      "transaction_id": "KDCN-2026-07-001",
      "status": "completed",
      "amount": 25000,
      "currency": "KES",
      "customer_phone": "+254712345678",
      "customer_name": "John Doe",
      "payment_method": "mpesa",
      
      "mpesa_data": {
        "receipt_number": "QI12345678",
        "timestamp": "21.07.2026 14:30:15",
        "till_number": "3653484",
        "account_number": "254712345678"
      },
      
      "verification_status": "verified",
      "verification_token": "VERIFIED_BY_META_2026_07_001",
      
      "invoice_id": "INV-2026-07-001",
      "receipt_id": "RCP-2026-07-001"
    },
    
    "business": {
      "phone_id": "101234567890123",
      "business_name": "KDCN"
    }
  }

Business should:
  1. Verify webhook signature
  2. Check transaction_id (ensure not duplicate)
  3. Update database: status = completed
  4. Send confirmation message to customer
  5. Generate invoice if auto_invoice = true
  6. Send invoice to customer_email
  7. Return HTTP 200 OK

────────────────────────────────────────────────────────────────

WEBHOOK 2: payment.failed
──────────────────────────

Sent when: Payment attempt fails

Body:
  {
    "event": "payment.failed",
    "event_id": "evt_2026_07_002",
    "timestamp": "2026-07-21T14:30:20Z",
    
    "transaction": {
      "transaction_id": "KDCN-2026-07-001",
      "status": "failed",
      "amount": 25000,
      "currency": "KES",
      "customer_phone": "+254712345678",
      "payment_method": "mpesa",
      
      "failure_reason": "user_declined",  [see codes below]
      "failure_message": "User entered wrong PIN 3 times",
      
      "retry_available": true,
      "retry_count": 0,
      "max_retries": 3
    }
  }

Failure Reason Codes:
  • insufficient_balance: Customer doesn't have enough funds
  • invalid_pin: Wrong PIN entered
  • user_declined: User canceled transaction
  • timeout: Customer took >2 minutes to complete
  • network_error: Safaricom API error
  • invalid_phone: Phone number not M-PESA registered
  • other: Unknown error

Business should:
  1. Verify webhook signature
  2. Update database: status = failed, failure_reason = X
  3. Send failure message to customer
  4. Offer retry option or alternative payment method
  5. Return HTTP 200 OK

────────────────────────────────────────────────────────────────

WEBHOOK 3: payment.disputed
────────────────────────────

Sent when: Customer disputes a transaction (chargeback/refund request)

Body:
  {
    "event": "payment.disputed",
    "event_id": "evt_2026_07_003",
    "timestamp": "2026-07-22T10:15:30Z",
    
    "dispute": {
      "dispute_id": "disp_2026_07_001",
      "transaction_id": "KDCN-2026-07-001",
      "status": "open",  ["open" | "resolved" | "appealed"]
      "amount": 25000,
      "reason": "unauthorized",  [see codes below]
      "reason_message": "Customer says they did not authorize payment",
      "customer_phone": "+254712345678",
      "customer_name": "John Doe",
      "dispute_date": "2026-07-22T10:15:30Z",
      "resolution_deadline": "2026-07-29T10:15:30Z"
    }
  }

Dispute Reason Codes:
  • unauthorized: Customer claims they didn't authorize it
  • duplicate: Customer was charged twice
  • service_not_delivered: Service/product not received
  • service_not_as_described: Received different service
  • fraudulent: Customer claims fraud
  • other: Other reason

Business should:
  1. Verify webhook signature
  2. Update database: add dispute record
  3. Gather evidence (email confirmation, service delivery proof, etc.)
  4. Respond via WhatsApp Commerce Dispute API within deadline
  5. Return HTTP 200 OK

────────────────────────────────────────────────────────────────

WEBHOOK 4: payment.refunded
────────────────────────────

Sent when: Refund is issued to customer

Body:
  {
    "event": "payment.refunded",
    "event_id": "evt_2026_07_004",
    "timestamp": "2026-07-22T14:30:00Z",
    
    "transaction": {
      "transaction_id": "KDCN-2026-07-001",
      "status": "refunded",
      "original_amount": 25000,
      "refunded_amount": 25000,
      "refund_percentage": 100,
      "currency": "KES",
      "customer_phone": "+254712345678",
      "reason": "customer_request",
      "refund_id": "ref_2026_07_001",
      "refund_date": "2026-07-22T14:30:00Z"
    }
  }

Business should:
  1. Update database: status = refunded
  2. Cancel project/service if applicable
  3. Notify team of cancellation
  4. Send confirmation to customer
  5. Update payment records
  6. Return HTTP 200 OK

================================================================================
9. CODE IMPLEMENTATION EXAMPLES
================================================================================

9.1 BACKEND IMPLEMENTATION (Python/FastAPI)
──────────────────────────────────────────

File: payment_service.py

```python
from fastapi import FastAPI, HTTPException, Request, Header
from pydantic import BaseModel
from typing import Optional
import httpx
import hmac
import hashlib
import json
from datetime import datetime, timedelta
import uuid

app = FastAPI()

# Configuration
WHATSAPP_GRAPH_API = "https://graph.instagram.com/v18.0"
SAFARICOM_API_URL = "https://sandbox.safaricom.co.ke"  # Change to production
CALLBACK_SECRET = "your_webhook_secret_key"
ACCESS_TOKEN = "your_whatsapp_api_token"

# Database models (simplified)
class PaymentTransaction(BaseModel):
    transaction_id: str
    customer_phone: str
    amount: int
    currency: str
    payment_method: str
    status: str  # initiated, pending, completed, failed
    mpesa_receipt: Optional[str] = None
    created_at: datetime
    completed_at: Optional[datetime] = None

class InitiatePaymentRequest(BaseModel):
    transaction_id: str
    customer_phone: str
    customer_email: Optional[str]
    amount: int
    currency: str
    description: str
    payment_method: str
    mpesa_config: Optional[dict]
    callback_url: str
    timeout_seconds: int = 120
    auto_invoice: bool = True

# ===== ENDPOINT 1: Initiate Payment =====

@app.post("/v1/messages/{phone_id}/commerce/initiate-payment")
async def initiate_payment(
    phone_id: str,
    request: InitiatePaymentRequest,
    authorization: str = Header(None)
):
    """
    Initiate a payment transaction
    """
    
    # 1. Validate access token
    if not validate_token(authorization):
        raise HTTPException(status_code=401, detail="Invalid access token")
    
    # 2. Validate input
    if request.amount < 100 or request.amount > 500000:
        raise HTTPException(
            status_code=400,
            detail="Amount must be between KES 100 and 500,000"
        )
    
    # 3. Rate limiting check
    if await check_rate_limit(request.customer_phone):
        raise HTTPException(
            status_code=429,
            detail="Max 10 payment requests per customer per day"
        )
    
    # 4. Save transaction to database (status = initiated)
    transaction = PaymentTransaction(
        transaction_id=request.transaction_id,
        customer_phone=request.customer_phone,
        amount=request.amount,
        currency=request.currency,
        payment_method=request.payment_method,
        status="initiated",
        created_at=datetime.now()
    )
    await save_transaction_to_db(transaction)
    
    # 5. If M-PESA STK Push, call Safaricom API
    if request.payment_method == "mpesa" and \
       request.mpesa_config.get("type") == "stk_push":
        
        # Get M-PESA OAuth token
        token = await get_mpesa_oauth_token()
        
        # Make STK Push request
        stk_response = await call_mpesa_stk_push(
            token=token,
            phone=request.customer_phone,
            amount=request.amount,
            callback_url=request.callback_url
        )
        
        if not stk_response.get("success"):
            # Update transaction status
            await update_transaction_status(
                request.transaction_id,
                "failed",
                stk_response.get("error")
            )
            raise HTTPException(
                status_code=400,
                detail=f"STK Push failed: {stk_response.get('error')}"
            )
    
    # 6. Return response
    return {
        "status": "initiated",
        "transaction_id": request.transaction_id,
        "payment_window_id": f"pw_{request.transaction_id}",
        "message_for_customer": "Payment prompt sent. Check your phone for M-PESA popup.",
        "estimated_wait_time": "2 minutes",
        "created_at": datetime.now().isoformat()
    }

# ===== ENDPOINT 2: Check Transaction Status =====

@app.get("/v1/messages/{phone_id}/commerce/transaction/{transaction_id}")
async def get_transaction_status(
    phone_id: str,
    transaction_id: str,
    authorization: str = Header(None)
):
    """
    Get status of a payment transaction
    """
    
    if not validate_token(authorization):
        raise HTTPException(status_code=401, detail="Invalid access token")
    
    # Query database
    transaction = await get_transaction_from_db(transaction_id)
    
    if not transaction:
        raise HTTPException(
            status_code=404,
            detail=f"Transaction {transaction_id} not found"
        )
    
    return {
        "transaction_id": transaction.transaction_id,
        "status": transaction.status,
        "amount": transaction.amount,
        "mpesa_receipt": transaction.mpesa_receipt,
        "created_at": transaction.created_at.isoformat(),
        "completed_at": transaction.completed_at.isoformat() if transaction.completed_at else None
    }

# ===== WEBHOOK HANDLER: M-PESA Callback =====

@app.post("/webhook/mpesa")
async def mpesa_webhook(request: Request):
    """
    Handle M-PESA STK Push callback
    """
    
    # 1. Get request body
    body = await request.body()
    payload = json.loads(body)
    
    # 2. Verify webhook signature
    signature = request.headers.get("X-Webhook-Signature")
    if not verify_webhook_signature(signature, body):
        raise HTTPException(status_code=401, detail="Invalid signature")
    
    # 3. Extract payment details
    checkout_request_id = payload.get("Body", {}).get("stkCallback", {}).get("CheckoutRequestID")
    result_code = payload.get("Body", {}).get("stkCallback", {}).get("ResultCode")
    
    if result_code == 0:  # Success
        metadata = payload.get("Body", {}).get("stkCallback", {}).get("CallbackMetadata", {}).get("Item", [])
        
        amount = None
        mpesa_receipt = None
        phone = None
        
        for item in metadata:
            if item.get("Name") == "Amount":
                amount = item.get("Value")
            elif item.get("Name") == "MpesaReceiptNumber":
                mpesa_receipt = item.get("Value")
            elif item.get("Name") == "PhoneNumber":
                phone = item.get("Value")
        
        # 4. Find matching transaction
        transaction_id = await find_transaction_by_phone_and_amount(phone, amount)
        
        if not transaction_id:
            # Log error but don't fail
            print(f"Warning: Could not find transaction for {phone} / {amount}")
            return {"status": "processed"}
        
        # 5. Update transaction
        await update_transaction_status(
            transaction_id,
            "completed",
            mpesa_receipt=mpesa_receipt
        )
        
        # 6. Generate invoice
        if True:  # auto_invoice flag from transaction
            await generate_and_send_invoice(transaction_id)
        
        # 7. Send success message to customer (via WhatsApp API)
        await send_whatsapp_message(
            phone,
            f"✓ Payment verified! Invoice sent. Work begins now."
        )
        
        # 8. Send webhook to business
        transaction = await get_transaction_from_db(transaction_id)
        await notify_business_webhook(
            transaction.callback_url,
            {
                "event": "payment.completed",
                "transaction_id": transaction_id,
                "mpesa_receipt": mpesa_receipt,
                "amount": amount
            }
        )
    
    else:  # Failure
        print(f"Payment failed with code: {result_code}")
        # Handle failure...
    
    return {"status": "processed"}

# ===== HELPER FUNCTIONS =====

async def get_mpesa_oauth_token() -> str:
    """Get OAuth token from Safaricom"""
    async with httpx.AsyncClient() as client:
        response = await client.get(
            f"{SAFARICOM_API_URL}/oauth/v1/generate",
            params={"grant_type": "client_credentials"},
            auth=("consumer_key", "consumer_secret")
        )
        return response.json()["access_token"]

async def call_mpesa_stk_push(token: str, phone: str, amount: int, callback_url: str) -> dict:
    """Call Safaricom STK Push API"""
    
    import base64
    from datetime import datetime
    
    timestamp = datetime.now().strftime("%Y%m%d%H%M%S")
    password = base64.b64encode(b"174379" + b"bfb279f9aa9bdbcf158e97dd1a503b1" + timestamp).decode()
    
    async with httpx.AsyncClient() as client:
        response = await client.post(
            f"{SAFARICOM_API_URL}/mpesa/stkpush/v1/processrequest",
            headers={"Authorization": f"Bearer {token}"},
            json={
                "BusinessShortCode": "174379",
                "Password": password,
                "Timestamp": timestamp,
                "TransactionType": "CustomerPayBillOnline",
                "Amount": amount,
                "PartyA": phone,
                "PartyB": "174379",
                "PhoneNumber": phone,
                "CallBackURL": callback_url,
                "AccountReference": "KDCN-WEBSITE",
                "TransactionDesc": "Website Payment"
            }
        )
        
        data = response.json()
        return {
            "success": data.get("ResponseCode") == "0",
            "error": data.get("ResponseDescription", "Unknown error")
        }

def verify_webhook_signature(signature: str, body: bytes) -> bool:
    """Verify webhook signature"""
    expected = hmac.new(
        CALLBACK_SECRET.encode(),
        body,
        hashlib.sha256
    ).hexdigest()
    return hmac.compare_digest(signature, expected)

async def check_rate_limit(phone: str) -> bool:
    """Check if customer has exceeded rate limit"""
    # Query Redis or database for today's request count
    count = await get_daily_request_count(phone)
    return count >= 10

async def save_transaction_to_db(transaction: PaymentTransaction):
    """Save transaction to database"""
    # Implementation depends on your database
    pass

async def update_transaction_status(transaction_id: str, status: str, mpesa_receipt: str = None, error: str = None):
    """Update transaction status in database"""
    pass

async def get_transaction_from_db(transaction_id: str) -> PaymentTransaction:
    """Get transaction from database"""
    pass

async def generate_and_send_invoice(transaction_id: str):
    """Generate PDF invoice and send to customer email"""
    pass

async def send_whatsapp_message(phone: str, message: str):
    """Send message via WhatsApp API"""
    async with httpx.AsyncClient() as client:
        await client.post(
            f"{WHATSAPP_GRAPH_API}/{phone_id}/messages",
            headers={"Authorization": f"Bearer {ACCESS_TOKEN}"},
            json={
                "messaging_product": "whatsapp",
                "to": phone,
                "type": "text",
                "text": {"body": message}
            }
        )

async def notify_business_webhook(callback_url: str, data: dict):
    """Send webhook notification to business"""
    async with httpx.AsyncClient() as client:
        await client.post(callback_url, json=data)

def validate_token(auth_header: str) -> bool:
    """Validate Bearer token"""
    if not auth_header:
        return False
    try:
        token = auth_header.split(" ")[1]
        return token == ACCESS_TOKEN  # Simplified; use real validation
    except:
        return False

async def find_transaction_by_phone_and_amount(phone: str, amount: int) -> Optional[str]:
    """Find transaction matching phone and amount"""
    pass

async def get_daily_request_count(phone: str) -> int:
    """Get daily payment request count for phone"""
    pass
```

9.2 FRONTEND IMPLEMENTATION (React Component)
──────────────────────────────────────────────

File: PaymentComponent.jsx

```javascript
import React, { useState, useEffect } from 'react';
import axios from 'axios';

const PaymentComponent = ({ transactionId, customerId, amount, currency }) => {
  const [status, setStatus] = useState('loading');
  const [message, setMessage] = useState('Initiating payment...');
  const [error, setError] = useState(null);
  const [mpesaReceipt, setMpesaReceipt] = useState(null);

  useEffect(() => {
    initializePayment();
  }, []);

  const initializePayment = async () => {
    try {
      // Call backend to initiate payment
      const response = await axios.post('/v1/messages/{phone_id}/commerce/initiate-payment', {
        transaction_id: transactionId,
        customer_phone: customerId,
        amount: amount,
        currency: currency,
        description: 'Website Design Package',
        payment_method: 'mpesa',
        mpesa_config: {
          type: 'stk_push',
          till_number: '3653484'
        },
        callback_url: 'https://your-domain.com/webhook/mpesa',
        auto_invoice: true
      });

      setMessage('Payment prompt sent to your phone. Check your M-PESA in 10 seconds.');
      setStatus('waiting');

      // Start polling for payment status
      pollPaymentStatus();
    } catch (err) {
      setError(err.response?.data?.error?.message || 'Error initiating payment');
      setStatus('failed');
    }
  };

  const pollPaymentStatus = () => {
    const interval = setInterval(async () => {
      try {
        const response = await axios.get(
          `/v1/messages/{phone_id}/commerce/transaction/${transactionId}`
        );

        if (response.data.status === 'completed') {
          setStatus('completed');
          setMessage('✓ Payment verified! Invoice sent.');
          setMpesaReceipt(response.data.mpesa_receipt);
          clearInterval(interval);
        } else if (response.data.status === 'failed') {
          setStatus('failed');
          setMessage('Payment failed. Please try again.');
          clearInterval(interval);
        }
      } catch (err) {
        // Keep polling
      }
    }, 2000); // Poll every 2 seconds

    // Stop polling after 2 minutes (timeout)
    setTimeout(() => {
      clearInterval(interval);
      if (status === 'waiting') {
        setStatus('timeout');
        setMessage('Payment timed out. Please try again or use a different method.');
      }
    }, 120000);
  };

  const retryPayment = () => {
    setStatus('loading');
    setError(null);
    initializePayment();
  };

  return (
    <div className="payment-component">
      <h3>Complete Your Payment</h3>

      <div className="payment-details">
        <p>Amount: KES {amount}</p>
        <p>Transaction ID: {transactionId}</p>
      </div>

      {status === 'loading' && (
        <div className="loading">
          <div className="spinner"></div>
          <p>{message}</p>
        </div>
      )}

      {status === 'waiting' && (
        <div className="waiting">
          <div className="icon">📱</div>
          <p>{message}</p>
          <p className="hint">Enter your M-PESA PIN to confirm payment</p>
          <p className="countdown">Waiting for payment confirmation...</p>
        </div>
      )}

      {status === 'completed' && (
        <div className="success">
          <div className="icon">✓</div>
          <p className="message">{message}</p>
          <p className="receipt">Receipt: {mpesaReceipt}</p>
          <button className="primary" onClick={() => window.location.href = '/order-confirmation'}>
            Continue
          </button>
        </div>
      )}

      {(status === 'failed' || status === 'timeout') && (
        <div className="error">
          <div className="icon">✗</div>
          <p className="message">{message}</p>
          {error && <p className="error-detail">{error}</p>}
          <div className="options">
            <button className="primary" onClick={retryPayment}>
              Try Again
            </button>
            <button className="secondary" onClick={() => setStatus('methods')}>
              Use Different Method
            </button>
          </div>
        </div>
      )}

      {status === 'methods' && (
        <div className="payment-methods">
          <h4>Payment Methods</h4>
          <button className="method">
            💳 Pay with Card
          </button>
          <button className="method">
            🏦 Bank Transfer
          </button>
          <button className="method" onClick={retryPayment}>
            🔄 Try M-PESA Again
          </button>
        </div>
      )}
    </div>
  );
};

export default PaymentComponent;
```

9.3 INVOICE TEMPLATE (HTML/PDF)
────────────────────────────────

File: invoice_template.html

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Invoice {{ invoice_id }}</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      max-width: 800px;
      margin: 0 auto;
      color: #333;
    }
    .header {
      display: flex;
      justify-content: space-between;
      border-bottom: 2px solid #4CAF50;
      padding-bottom: 20px;
    }
    .logo {
      font-size: 24px;
      font-weight: bold;
      color: #4CAF50;
    }
    .invoice-title {
      text-align: right;
      font-size: 28px;
      font-weight: bold;
    }
    .invoice-meta {
      margin-top: 20px;
      display: flex;
      justify-content: space-between;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin: 30px 0;
    }
    th {
      background-color: #f5f5f5;
      padding: 10px;
      text-align: left;
      border-bottom: 1px solid #ddd;
    }
    td {
      padding: 12px;
      border-bottom: 1px solid #eee;
    }
    .total-row {
      font-weight: bold;
      background-color: #f5f5f5;
      font-size: 16px;
    }
    .payment-verified {
      background-color: #d4edda;
      color: #155724;
      padding: 15px;
      border-radius: 5px;
      margin: 20px 0;
    }
    .footer {
      margin-top: 40px;
      text-align: center;
      font-size: 12px;
      color: #999;
    }
  </style>
</head>
<body>
  <div class="header">
    <div class="logo">🐺 KDCN</div>
    <div>
      <div class="invoice-title">INVOICE</div>
      <div>#{{ invoice_id }}</div>
    </div>
  </div>

  <div class="invoice-meta">
    <div>
      <strong>Bill To:</strong>
      <p>{{ customer_name }}</p>
      <p>{{ customer_email }}</p>
      <p>{{ customer_phone }}</p>
    </div>
    <div style="text-align: right;">
      <strong>Bill From:</strong>
      <p>Kingman Digital Cyber Network</p>
      <p>Nairobi, Kenya</p>
      <p>info@kdcn.com</p>
    </div>
  </div>

  <div class="invoice-meta" style="margin-top: 40px;">
    <div>
      <strong>Invoice Date:</strong> {{ invoice_date }}
      <strong>Due Date:</strong> {{ due_date }}
    </div>
    <div style="text-align: right;">
      <strong>Transaction ID:</strong> {{ transaction_id }}
      <strong>M-PESA Receipt:</strong> {{ mpesa_receipt }}
    </div>
  </div>

  <table>
    <thead>
      <tr>
        <th>Description</th>
        <th>Quantity</th>
        <th>Unit Price</th>
        <th>Amount</th>
      </tr>
    </thead>
    <tbody>
      {% for item in items %}
      <tr>
        <td>{{ item.name }}</td>
        <td>{{ item.quantity }}</td>
        <td>KES {{ item.unit_price }}</td>
        <td>KES {{ item.total }}</td>
      </tr>
      {% endfor %}
      <tr class="total-row">
        <td colspan="3">Subtotal</td>
        <td>KES {{ subtotal }}</td>
      </tr>
      <tr class="total-row">
        <td colspan="3">Tax (0%)</td>
        <td>KES 0</td>
      </tr>
      <tr class="total-row" style="font-size: 18px;">
        <td colspan="3">TOTAL</td>
        <td>KES {{ total }}</td>
      </tr>
    </tbody>
  </table>

  <div class="payment-verified">
    <strong>✓ Payment Verified</strong>
    <p>Payment received on {{ payment_date }} via M-PESA ({{ mpesa_receipt }})</p>
  </div>

  <div style="background-color: #f9f9f9; padding: 20px; border-radius: 5px; margin: 20px 0;">
    <h3>Payment Details</h3>
    <p>Amount: KES {{ total }}</p>
    <p>Payment Method: M-PESA</p>
    <p>Transaction ID: {{ transaction_id }}</p>
    <p>M-PESA Receipt: {{ mpesa_receipt }}</p>
    <p>Timestamp: {{ payment_date }}</p>
  </div>

  <div style="background-color: #e8f4f8; padding: 20px; border-radius: 5px; margin: 20px 0;">
    <h3>Next Steps</h3>
    <p>Your project has been created and our team will contact you within 24 hours with:</p>
    <ul>
      <li>Design concepts and inspiration</li>
      <li>Project timeline breakdown</li>
      <li>Your dedicated team members</li>
      <li>Communication preferences</li>
    </ul>
  </div>

  <div class="footer">
    <p>Thank you for choosing KDCN!</p>
    <p>Kingman Digital Cyber Network | No data left unguarded. No system left unsafe.</p>
    <p>UN Vendor ID: 1200471</p>
  </div>
</body>
</html>
```
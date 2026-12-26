Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255024;
	b=40H4inNU53AK5Q82XuwXJj5WBYGRvMycuo2eTm1LhWigt97/PeSb4NqkQPz1IgG4VPy+
	 P+izXF9ok9jNxjhNsQzn/soXsD0sGz8IAnfNtfBWfUIitLR/CRoE8vNRBclE5fzDejyru
	 3WL0AT0uTtSKftK2Nl6Lk9hkpBs1b0m+uPDhVYIL+Emy8tiMRE80wT+JXVNDwzQfychLc
	 ZQX9ubUgYSs8VAbW1jlIpkCeItqqWUnOIEPiqZA22/6FdhxkuqVh4I/2hZN6ZjkDqc9BO
	 ZS03+mTg4awzd7ob0JSzN+L6GGt8AtUJOXhCB2eak9KjACnqOnZ15I5xCnqQGw6t5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
	b=ikCZhb9cDIwfVocVEj1wRqex2iofZT6ugxEhOtIA8MakTZQihrEdv8spF41C4+jTyEw2
	 2cnwB9LtidGJyIc630hRZo7T9wt8rhsvbz8WEpGQDSADxkqfvnjA2FOetMBtqAvyM0wqJ
	 doVHyRXOaN633wWbrAuPHS0DjtsyB6wITHG5mgBg9WDX2S34mlIk8cof2zr32KMo6H/Ae
	 apWfK7R8H/GQlUWHKgSsecljDxanaYbNiHYbl3OpEYjpbLlEZ9sMXye5kmlyxhnlHQdWM
	 hPUbAOVxu4qREkVBpKYMW5lKVej3IlbxEQ1zyQkIDXVtErTm454A3HPdTWSVZGDkJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HuiyhQ7s;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE9A606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HuiyhQ7s
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-51f2e9e6987so2268729b6e.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255023; x=1798859823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
        b=HuiyhQ7sqrLzCu/X/DmKxidY7iwVNrZHcmxIoCED0lmc1Ltj7YwLHWAEsm3bulDDaG
         vWc5RsQyxh8vSfxnINcrnm3Dt6UYcSBM7Lk4jpCB8LRbl2apFGUL8PppKGE2XFDZ3/X7
         3JXzdCgT9lWLMqn8gE5i3szDaOfNooJY1wJB7yelnkVzxsgVmiQUWcwwii/U8HhEqkIc
         9vJlmYiyxmJGWA6m5sfXUv2yTN0kwBr5XkhINQXWjQhRdtc9XsImZTyimgkWnEOkNqCe
         GYofrOfSHkoQNQEhgquLie9Z4tInoDibUsqdm+uzbMHiZbQnVCsn8YD9n8j0BnoKi7LR
         cgkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255023; x=1798859823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2DGJ61yueDL2T+9LksGIkh5tFKblqgv/1bJEkUVoa8=;
        b=OgGhyTyGgvZoIMsw3sIreOQs7pZIaFzatPNpJbHFEzApAFnF977+S7GWQ5thezv6a8
         UxRXguPWo6lsWQPD633vOaqtoINy94oTniZB1gc+rMWdGBfb/dkXn5PwracMvOc3ux0c
         XhuPiZavrLT786AOdbwae25C6VIWwog1Ec+xz2rGK1vQMu97Z6otba044vh7+jexSmkE
         m2tySii5F7tZuEe892Nf3+RmOPV1hzz+Gb0cNELz4WoXfVhSbN2WQLwbQ4Qh5KafLEX3
         T786X9bgdXYvYGKxncwF47w7jjZaGB2KaJA6wJRDUaqWGHgu99pA2dkr6R4bdNBuMNm6
         MjeQ==
X-Gm-Message-State: AB4q+uESguVF5r6rRCiZzmxWJAjHvSaj9+KwgqPKQB9mIgV0gG4CpO3l
	FIl65hxo56IdH+pu2pYOWFUfrh5RnfpFqn0CP7ixP0ZW6ZwD+Hqevc3zMfRYNkMSGzP35xqxRUk
	1xOfVGwI=
X-Gm-Gg: AZFdTZeFrhquOmF6sW6zq0A6QXHq7P7hVK7UY5yoeiIB/HTKBM1ZT5SNkTn4e4sd9uT
	NkHV0XPUVwJOwgLJvFTu/M4chncfsWp4FzZLQQSjYQlY9sCmQkJkkkjiSwUWLeqLN2P8Pimoug0
	aqeN+psyewkeXKwIiyBEY6ilr4b/5hI2ugzUNZsjX45H63PGgbYjwkYmI0vAPj728c5sYTMTLRV
	gNmsvMOhflVAujKSWa4O+conGuxsSBU5VVOXtcm/XLjx+TG4pHbMNJVv3NRfC04a8pR4YZkqagB
	FhCVwZVjvpKdh9kx5C/6oJlm0Ca0ZvpfB1v9VTnPmbwR9cTmT+u8jzx0AoXEZaQ04vrvTmZjS7q
	8KP80fP2gKOhYDbbKEp517/r0hlaGLg7fhOQzE8cZ9WZB263dxP+hD6cfI7k22hZnhcdDwALkOv
	frmDZvmr8LJKwRxpdGw9o+ue50gpVc/H1G8Nd2vb+ccU+sgr1nidjqmuPdrSzZKUcOEYgUjwVCn
	1Q6JexQUld/nbHxRk5mJFMtbngKh6GzAY7Dz5ZlJ51L7wxGTb5y47S/dwALoAX7jcnXhluzjWK0
	e/9ikHH9xc98LpTEkrWRCs6aMYZ5Yi+9dc7pDiYUNbWx3ZeWl3ePv3ASM20Igxr9czJPJo0x6n2
	IOrG8dWbukHDm2kpPeULAeRlsHtdoA7ikM448sVy1h7tHBAbmkyGuB4MVeSDjzlPwuy5jncM00z
	SwAJU=
X-Received: by 2002:a05:6808:1522:b0:4b8:46e3:e220 with SMTP id 5614622812f47-589a2d29541mr7721787b6e.12.1798255023231;
        Fri, 25 Dec 2026 19:17:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:17:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 3/3] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:16:50 +0000
Message-ID: <20261226031650.3147419-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Samridh <samridh@modal.com>

Commit 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c upstream.

io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
socket with records a short receive is a whole record, and recvmsg(2)
returns it even with MSG_WAITALL. The retry appends the next record to
the buffer instead.

With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
socket and a 120 byte buffer, recvmsg(2) returns 50, while
IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
record. If the second record is 70 bytes it fills the buffer, and a
linked request runs although a short MSG_WAITALL receive fails links.
With one record queued, the request waits for another record or EOF.

Only retry short receives on SOCK_STREAM and AF_ALG. AF_ALG sockets are
SOCK_SEQPACKET but have no records. An skcipher or aead recv(2) waits for
the rest of the data, and io_uring needs the retry to do the same.

Sends keep using io_net_retry(): kcm_sendmsg() can return a short count
for a SOCK_SEQPACKET message and continue it on the next call.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
Link: https://patch.msgid.link/20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 has no io_net_kbuf_can_retry() in the retry conditions of
io_recvmsg() and io_recv(), only the io_net_retry() call changes]
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 8af35aaf2114..39e82ce75d51 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -107,6 +107,18 @@ static bool io_net_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->type == SOCK_SEQPACKET;
 }
 
+/*
+ * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
+ * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
+ * the retry, so leave it as it was.
+ */
+static bool io_net_recv_retry(struct socket *sock, int flags)
+{
+	if (!(flags & MSG_WAITALL))
+		return false;
+	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+}
+
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_async_msghdr *hdr = req->async_data;
@@ -862,7 +874,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			}
 			return ret;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
@@ -963,7 +975,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
-- 
2.55.0


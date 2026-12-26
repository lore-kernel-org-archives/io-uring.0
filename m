Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256600;
	b=FvhomLExIn+dt6KzmLmb5FeVzqA/24/3R2DykB4pFVKFKeFNTUzQddjggaYZUkck5crr
	 PqDKR6EKenE0JGJgFaWHoPZhfjePcPw18PZ1Xb2mRFGPiJWqlkf+GV0qgeqUzIYXUb87M
	 8H2JF80EzjXW3zADtWpc9D+ZlNj0Mj5Pp0QSJSIymFlfhRk1He0NTAGWl4chKDboolE+7
	 LIF0PEjFSjeh1Xyw4O42n3PJQ2pa7hxv2bOggl/eHGCU1jdLPChG9GtgYbXOsfvpEaI0j
	 Tj18Tc15Ux77T6ipISWzER9mHskz4cKfdDtpZr2ZCfANjTrXVuEZP7aG7QrrRwrQrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
	b=Bu2h8G6VHXRBkZAtRQBQmo/P7Itvd2Wqs+I1pSTY2Dw51A8pnC8yYoSfzkIEvlqyhguV
	 DjYRF9+EIuWmMja3TiCaxYnKrRJJi4sSs/YnooKV0OeAhsqMr9pDqZqIXldfKPFEHitXN
	 0yeYbQhWdTFAF9YDb9lVWtXRAnHd5G5VfouF+uTMa2I5blFXJKmvE8mf1gWBb2+2SCFEt
	 RqRQ3PjVKmJHDcIvwFBBSEl4sspHHofRlv2PEzMD02iMcKu+QkUh7pcZ/kkUvNsRCaHCn
	 XE/JZSm8+UL11kZ5llz7OW3OWABmUF1fGZ6eeV1VxLbekvNZXfr4GxTbOIKUZmfL55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c5XJbVhN;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26D8606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c5XJbVhN
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-732d3364b75so2144810eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256599; x=1798861399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
        b=c5XJbVhNss74FBLZ6WDRcb0EdvNQl1emHLoI2W9dtBto+Hena/QX0vnVw2xnNqjKEI
         K+V/JjNmr4Rh22TCwBsPj+EH+k8XI4KLDZj5wkRqArVIwJtvNhkX/Erb+mnWhfn1jInG
         fDmSjcDBmkFRipVr5dPQlz016ejd5gRt31CaRxGelO9NStVyp1xKjEy+gzMCsYL6Em4J
         df+iLq4/ufROKCd0o3lN9gEnHdvzCw26yRJBk53kbwYnKkSGzF9S+KzvYA/FlmpNnDI+
         eu2+Velt4jNtWA/CkZwj2OE173sp4PbulMMugbUzlCEnNYBC+fiT8SxA4AhSmucCn28L
         ZOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256599; x=1798861399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
        b=fo4FmUGuuWSJjeMCCfS/GycL1FUZRLkcv4nmg5xFbLbWIJjQfFlFiHQNQ9fMoe597k
         qNR8P7wdTKN7XWvpZwW3ZXCSbAwrKmP9u1aMyvvjMdz8w9H2A69GOMy6iKpHk3Kc8mwe
         d4HTrKNfUp0I0pO6lOixl3VNu/idJHy+FJgeKM9pHr9zHsPzumVAR4Sgt343LucEtbTn
         bskyDPOCc6fgmEBxXZvlEx0CRMADk2Jswu/ek4K77ooOEjqZJv8+dXID+HJuBDffXwrA
         mCCOfdO1sGZf9cYTQYjDw7Dp/i7S17Gs5SWwgg5K2j44vKfFBcl7pxYIJvZkzAMLPHrQ
         lgew==
X-Gm-Message-State: AB4q+uFg++t4jfzJvVLaihN5h0wDfKlhVCDgA/HZo4VwjzdzHLa9T+cA
	+px0iTaqRTMYuKeVV7z+HpwP5ISX73Pu+xISUoeM9z/1H261GOSEbhdT2yaaqGAg3Zo=
X-Gm-Gg: AZFdTZdycdcYXjSIwvL8fP81N4nPIdHKDCgSdEdkfvjGgsncomrLrTySMqBD31/AhXQ
	XvD0m8njX9jzYkSQfgRoozzZoD29Z1YUZwGf6zXMEkIN/mihLNgkSrx47x7mDMAkuhw6YeF/4v+
	+KidEBcIwlrW2GS+ARkBdxDcM+9clXHzFdVFlvwzx8Rwonb3TBacfaCeCtLd08CGo+4xI9L6omX
	a8H0JeSS5ds4fG8mJfaLQB2RHgxa1Doe2Wt6yd8B5Y8JzrSIrOCvLqMxG28qrWEO6pGVTT+us17
	AD5wanMfzaknmbZFknSdHmQBdS1Jye3Mc/iVqqF/9XmvbRvnwfGx/Yiqkc30W15eHN/4Q/gYUMn
	tNw41n1mM65YNItDSx7APTS5P7wZSEYw0m3DJC8JTGsztGcy/2YkYFejuMyZUlcZgxMGy7ktcwM
	/pTA0hj+6O0Jb/yCMrc1pz0uUVHcTgQwpyJorxCxGlsjI2SM8QT01TqaZoq1oToSMZkgyvmuaPT
	C/4FNcWv1D/ZcRDbVHQRHow8rAaXvGIzGpoGgqn68bFbbG27STeEDbsF9ivxjCc7V4aeq8iZ2q/
	Lq3F61zHo3t9TD/XLU7YSKAJnp2cLOr8JKhnNJV1VPhNCRgTTxX9idXV7AG8/S7jb1hDyFbAuJI
	+ZBj/dMahUIkM4hXv/QVGfXjjYazJg0IcwoHO1UPmUk7G1uPRNkY23Ov9LQ==
X-Received: by 2002:a05:6820:3387:20b0:703:4a6a:5111 with SMTP id 006d021491bc7-73ac8ee70a6mr6693835eaf.89.1798256598808;
        Fri, 25 Dec 2026 19:43:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 24/24] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:42:31 +0000
Message-ID: <20261226034232.3326424-25-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index e166da2d6433..0eecfcc57341 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -159,6 +159,18 @@ static bool io_net_retry(struct socket *sock, int flags)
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
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1126,7 +1138,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1299,7 +1311,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->len -= ret;
 			sr->buf += ret;
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833775;
	b=kQk51mgi6rDroNZ3OyHqw4i3iaHGB7jkqxzi3Mc1ifKexpii1Pirifq7fRZWiIECdZYd
	 ZlcIFUdM/rCV/Esa/UiO05WEBUABJifrIv0T5HyeBLvEaA9CacyirI8Q6tDzX1TJVFCrF
	 odIbJr/MA9s2mporwZYBqfGH4XCe+TQWsEpewAi/aLjW5yLO1TVCXR9bjGsDi1zINPar0
	 keQvL0iZ0nkOeV2lc7WNvUBr+3JM88Jml5k+jbx0JR9Z/POUpkke6gz+D+41EBZtmqOEM
	 /awt9tQsNYB6t2+qGW/F3zX8IeMmmVuB7OY2UEi5YlHwIDr2HhmaVo4S+UBdoegMyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
	b=ON1jzFJf52np8S0Ai4YRbpdq00mT1NqnR2Tbf2zInwiAOIiut6RKsashuZm9Gbej08BH
	 baxi9zFXA2CNJxFzcM0jorfy7Vbp4pm+AD33ZqP62Ub+JfB7Ssd0yc5hsDtOtDKB/vBR2
	 Xn53Vu01gOHESs0uz6tVnqhS1V07NEyHdYPO4ug8bjBCGIpCadCk8kSZu8KDwbm15B7nk
	 KY88M/BB++d8uf/w6wCD3ia799dk9Qs67SZTIaiXnjrx/X4gIfja5JcHZr9/oWiFR5AQo
	 m/4e/E1Ic4jysl9YupsVvhYn26HIn2WZ5MmAMhaoQyuj3RVkbETokyS32+YGH9/D/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PjaRgmB7;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184D5606A68A
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184D5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PjaRgmB7
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483a66818edso4558479fac.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833774; x=1799438574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
        b=PjaRgmB70R4/J454M6UnUFbM1tTLgWMR2X02+ZJKl2WUiWkUTnrG1xfUiLN9thBD9G
         d6XvSqUiXsNp+Lw0zffFe9qxQ3uPsaTrJ4taBvoa7lf53yooGsdvTGXFr1oAJiIXyDvj
         3EQeEb3me3fAqiXV8rZUUuy4gAfsLWS9++TZHec6xclSMueSUwgijypRT5s8NTdse2Mf
         AsyUOUVexlMfW5sF9biRH32fLDqCfGwlG4GiHqgw0Eabx7bR+NSkiw4/fH1Yq6aE2VkV
         fUNCuNiYGydxT3r4FmtsfQ5baBYtK8bXMof8uEkZVww7PdR939KysgxPP57/bcecK4RQ
         tZ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833774; x=1799438574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YYH+NRiUvHGk/rUxVUqmxAoYxuY1PX8yQmmQ0+SHnNc=;
        b=M5dxZNSR9cxDbezgekvMfz8/MEoee9tN6wqET8wQSK/tqwKwL1reVRl8NmWUTt+2P5
         S7l6iPhjp44DePDYxkjRjcZnGQ+w33ESlgnzlCiYbxK/Lw1PcFUdPcYXDSXrRfIwPCXr
         /Cuc0ekYgPEr6ety5aVhNFtUSMlNq9Wvq5uDCya4/Fty828Iz/jZ3p+uTLTeyEARTgXy
         k3gcU7ExfvJN2bueOiVTTUOnpaj3RsGLmAsrgKvY/jXHBccRWIcL3Sp+fpXMRCVX1XLT
         iGltdvULlp/qcNjJn3LHQeU5rAB8jvQ9NUhYU+AzY3bwaMWlVw66hSqDMklRy4i5TfTf
         wETQ==
X-Gm-Message-State: AB4q+uFeBQJxQ2QYRZBhuD1VTMc33q/B2Ch/RelpqmbyDobzLwt+PCzx
	spfBkKCD/Ce2qd6vXlx/kgYm8OQxdWJgdv0cpp0NMUTJ+IbuVWl+giD+2Hr+E7rGFj4=
X-Gm-Gg: AZFdTZcPH7Y6NlLypRr22dkRrG0t9tuoJfNGq+iRiBTak3U4dfNW9zk3MuiTgJIzFtT
	yoPwmnFU8pap2BjUi0Gq8QPZcF0kWcpm96YTZx5qynDh3PQLsmisjSbHfPX2msRZKkWVd64qWm2
	q/gYUcyNKxP4Ch4Nnb/yJ9qEz0BH6xhMGjjFAhkA2kFUUyGsmOOgASRTvsmjvYgGFBtgqzV91He
	yjH03gr78U7H6jnqvyKaJ0goMmT4ohUyGDRTr0ztFZT3iOlIHdWZH4pznD5l3PT5N343dmpaw8m
	uqmtLxC7Nfs4IeaAArKUb5ggh7Rg7dnAKI1OotFaAHtjV2tdFxj0/I+aLt2TcLMhOf6a/kOsvp7
	MQuOjYwr9JruEoQah+PBATWpUUjvx/R+Rqvp7DPyAnLd5N6il3va5t0/H7XurYmXYtgcuA0Q9iQ
	bKG5SgNMLduVoyNrDSHz0tdObPMWxWHs/UjCcnus3A7i5fOwysj+8AN/qbuAz0qJ85l9jkvBcaT
	+/PF0/uGsCeAZQxq9Lpi53frNrwnldCt57xBMNA2CyX33R2BfPzd1s+yURlZoQEryoJXSTf/EJD
	tIA2pyNj5V2VVdbODzQAKDd7bfbkfTr0ybNYtIq+UqRPom4VVIByjOYUIuGN8GHdc5yTKn1pR/C
	gVNrCHbMOPYZIg2sSQnVBxw5yfH+X9szVxPe/A9zQmQaMlm7RyjwlyimqXg==
X-Received: by 2002:a05:6870:9e4a:b0:514:ed1c:2884 with SMTP id 586e51a60fabf-51a76637b2bmr28342354fac.12.1798833774012;
        Fri, 01 Jan 2027 12:02:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 8/9] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:02:34 +0000
Message-ID: <20270101200235.2868480-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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

From: David Zhuang <i@dz.ax>

Commit 4c25bd97ff9cfd044e7dfa67f0faa5c667ce84cf upstream.

If a MSG_WAITALL receive on a stream socket comes up short, io_recv() and
io_recvmsg() retry it to get the rest. With MSG_PEEK the data is still
queued, so the retry copies the same bytes again, right after the first
copy. The request then completes with data that was never sent.

With "AAAA" queued, "BBBB" sent 50 ms later and an 8 byte buffer:

  recv(2), TCP          8  AAAABBBB
  recv(2), AF_UNIX      4  AAAA
  IORING_OP_RECV        8  AAAAAAAA  (both)

If MSG_TRUNC is set as well, TCP copies nothing and doesn't advance the
iterator, so the retries keep adding up. An 8 byte receive returned 520.

Don't retry if MSG_PEEK is set. The request now returns what was queued.
recv(2) does the same on AF_UNIX, but on TCP it waits for the full length.
A short peek that would have been retried now fails an IOSQE_IO_LINK
chain. IORING_OP_RECVMSG with control space already skips the retry, and
can complete short with its link intact. That doesn't change.

This includes sockets with SO_PEEK_OFF set, where each peek continues
where the last one ended. TCP and AF_UNIX return the right data there
even with the retry. But the peeked data keeps the socket readable, so an
inline receive could use up all its poll retries in a loop before it
blocked in io-wq. With IOSQE_ASYNC it could collect the full length
without that loop. Both can now return short, with the offset after the
bytes that were peeked. Also, an offset that is set need not be used:
MSG_OOB on TCP, kTLS and sockets on a BPF sockmap ingress path ignore it,
and there the retry repeats the data.

AF_ALG keeps the retry. It ignores MSG_PEEK and doesn't leave the data it
returned queued. A cipher whose input arrives in parts needs the retry to
return the full length.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-1-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 0d66703b7433..4125d7c87971 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -110,13 +110,21 @@ static bool io_net_retry(struct socket *sock, int flags)
 /*
  * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
  * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
- * the retry, so leave it as it was.
+ * the retry, so leave it as it was. This includes MSG_PEEK, which AF_ALG
+ * ignores.
+ *
+ * Elsewhere a peek leaves the data queued, and a retry could return the same
+ * data again.
  */
 static bool io_net_recv_retry(struct socket *sock, int flags)
 {
 	if (!(flags & MSG_WAITALL))
 		return false;
-	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+	if (sock->sk->sk_family == AF_ALG)
+		return true;
+	if (flags & MSG_PEEK)
+		return false;
+	return sock->type == SOCK_STREAM;
 }
 
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254916;
	b=cMJWwSEUoW16BZPfEY1vpSfDtRS/eoL4Ez+fdp2U07AJ4hrh5KKeqhwcfB0Fk04rCWUu
	 QobG8XDa3KQgaRIS/ilNVJThDVV2Rrlf+YPflYbL+GAKO/lWLLee+oQYSP4O4i5h07B32
	 mGPXXz7bhB8XAyXD2i5+jXQ8s9LauroQsEp+mdzYKuaRHNUJ4Twbhr8yUpCF3yqVNQLJp
	 GUhbMmGiedlC4vEyfwBQpz5MX3Izz0St+rjXUJfr6rQ9uFQjl+ce6VYqwd68M9CELSxNS
	 M8XvsMNzGS4Ry2nvrjZnim+OQERdQPO8t6uP7F/Run10p5yOovt83znOik2YQC4AwUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
	b=Z4BxTWOlDCuZMGRmJOYsDQZu21G3BmQzQsVP2nbRvFoyI2ITSAOlVqrQLuqiOGQQCMp1
	 pXxctGixSdW2AVRaDKwDyRtgOUe1scjow/RTu7w+LimDMg4EtI/vp6daF7/NpJ2gRE/zi
	 1d052r4rna6JSTwGdDUsIgz9c3VRd2QtYApFFinRWyXFtSSP7Wj/Gkabx/f/5h+nTf+w1
	 s+CPehKIe+HiFtfkbdi1BeVCwmIrrk1LqJdo2/UWj3JBC9cbkSw89IQVO0RBMzeKcwpbD
	 NaK8SdZzpIiEGhykwo+sQYIqEC+cNDEmb+Fnkd+W1xmHbKTjCF6dWrMXO+v9MK2hGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eTTbu8RI;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C52606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eTTbu8RI
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866c0001811so780944a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254915; x=1798859715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
        b=eTTbu8RISZ9rHMMFg1DAkq92xCKvq83gxmGs2mojPJ1M792ieMRpqZHobi542bEPPY
         NE/a0ekXmqMIVHwqk7rAwKO9xSphNDSx3T9E3ORDC7uL0nB48nn0Ku960f5RnDUk27b+
         W3uD6pC5vf+VjTrC+8HNqMGj+gr/s+7vKTQIOGuBp+47mhym68PTwR1RnMqZWNf8PJX2
         0zO/w30HX5PwDlB8pardcInaPSJP8EwCMI3ireyjPhYYb5z3isMUs/a4Hccerc52zNht
         at6MgPqJd6j+mJjxognSdCpLr+m2vaZb2F9SaVaqCqGhHGlFsc6qNbKClf2YxWr9stp1
         Yk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254915; x=1798859715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqtSaBql3jb9AcQDPyRp9Lw1hNFRo+6jrdIfokmAw/w=;
        b=rNx/X639aSaR5GYSe1geks4zuHsfasTSPE9D5fC9xvPUoyRwc9liIFW4gcIlbIPhtp
         oi7qPK+KoMkLtSjXSppb6/K0A79SVHDugj6ODqJRoCtgIAH6fj0HwyuuibLykvo2NnqJ
         1NellhNd/akfRJftU9lu8NazRZGke4ltvhxfKbvaUcNL22EJ20tRjS3VwgcPU089kefa
         2geVf95CJrzvpsLhp+noFFnAOdxNRN/g8S1hXG7dgCscn4sV054S60ZWIZuMpYCj9F6M
         uGRcoHOaif2Cc+RvB39UdvxNo3kdWAsTMOgyLdJaDbtVWb3PJxlXHEsTD2vUeNk1l9Za
         Pg4g==
X-Gm-Message-State: AB4q+uFe0vjsh00Opa6dDGg20mKgCj5Cv+OAxt1wtgXP76YgiN2qfSDn
	xtBpempCbxagXq41sLmgLMa+0umEqFlzez0XYkbSbLXbnP+znhWvySyjdOnhIdmAkd+9o59zpFn
	LSmv6uoY=
X-Gm-Gg: AZFdTZcyCHPwlgOukf80giXl7nM01u56rs5KNpPk+qySDWJfirvSQOeAXhQEbDupscY
	DAtjUiMu5gYC/Ctm4pH2nsHlOVf7BnWeOG4CXlgTtImpGpY3gsoq8xbeGtiWXH0gZGyfWhQuRNQ
	blTL0tcjznq03TzmDuZzdSwZ2PYk/w2R6+Wzc/6EXQgfyONxGUNaPjsSxEzudgSF+siu8Aa+HAD
	skVpTk0V+FsAhYYqsFXQ/jzorM7lSbya3VP19tsEoqOa00DxOSHSwlXP78qMV9Qgttt284l3JzZ
	Y8XFWxnlR90Phg/y/hztj+N2X7tptdL4i/hdF7hu6VQTXIAyiUJKU7GnZjuRxmw4Z2yu3MRxVJz
	gR6L1Dab1+0LH2MYOdMxucTqRQIOdKancTjSVa7EApztQ7COtSZady8DRLlT3gfZwP0OE0SrokX
	SQPqz7LyImACGfYGUR/T7F+3ulw+BilFJW8wTOjtIyE5P+z2rsV+p2lkDdWfLvLReoWUGx8ZAgF
	CCmOF8BaTO7o7ouZ9LbGPFMPraLYtMdSw/WG1hYkgqH+iuSPxi1wFLcvPV2YcNqI4oDF+dpPyuJ
	YdD++9jmQzsGnzl92U3tK70VkVcQDscp4ocLEWDEyUubA2FNJgDZS3MPnlf8N5BGyp9I16yb9HA
	pQWMRGGxIY+IvoLNSXu75NS6AmxO6V7Wei4NoF847Jio+aMnol3RLky1gQhA=
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr8544022eaf.27.1798254914758;
        Fri, 25 Dec 2026 19:15:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 21/21] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:14:33 +0000
Message-ID: <20261226031434.3144574-22-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
index a418e47e93e9..33622554b1a7 100644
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


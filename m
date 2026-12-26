Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255009;
	b=3BMioKhPTFKcHLOGq7j00awOk4c5RoB43hxdOa1RT0Mw+1p33Jp5D+jyOPWIdqzz8S2g
	 08qjXZ8ZFo3vfmKMezdCc2HWG7fpW+/to2OaR1zuX06w53D/tT+PMVb++nvALn7YGXIH3
	 8/alE8/done7ceiCjIwyrmoWQSL1ir8knVnga4flP9GMRiwgejVIMA4CBk8hwzpfnK/Ul
	 Pg2mtiwtPnwVSoWV6oqp6fbT7P+meM/D9OhenSJWP3+0ZCuwoBLj7QhU+Tm9g25T6Z4SG
	 YEYIgkhgcJAFp/OUT8U07ImBXeV2JxZMpC1NA4PAFmEhS7zFYLLF2xuYoQYZ4yxAnDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
	b=jKdLQDaG9N1pp24pApGt54llcMchFy+aDutxIzoWFJWOms9vl8tjxTwCav6czGzkrWvg
	 nt3Eb2RaqokbNrMmTGehgihyFQHHiysZlChJlBIyH5iGD4RDH0DjfRFr9tKjJmWvXUaFD
	 0BlDet0fZz70PM1Takajy9aLmeKoRdmUEg4hHBXXarsFcpJLTtcdM8iX46OQ7eMF7yX/6
	 iMWPYjV+b9tqe8wHC8cIAUZcvkCywH/rzDv8urPtue/CBgRcNmXjSpbIbtpsOr7IjbqCF
	 IuRIc0ZQrxMOsRGVUKQ19XRRapGWw5nphTq5wYzuH6KKn5MeG24NuYd2O0YkHRVrN8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VgPRxOvj;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DCF606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0DCF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VgPRxOvj
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48ed0b68895so2430040fac.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255007; x=1798859807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
        b=VgPRxOvjQNZBptYkMwDT/Nb2B9z2Gdu3E8C+q5J6yHyzulwUgjzLLhxikP+6aagedv
         hDAvj+zkJUCwGW02DmLA3EKAT8oHrf4XX4MHF0eGbxJKmb4+QH7CQINqxRR4gdA87BOc
         6JEyVbZJqq3DRusj8mFSz+1Bbg7M7RYtttV54wX8f1JbesS1zcJjQr/jlbuxMNvBdSp9
         FWRbe2IwFsuFGEfXsizytPt+u8cmHuh8ZcQTDPKeAIetbjykdGXhoEM/6fIRK2KMDxuA
         VWQikc9ndWIK4e7vNiNIhhSP9OZ+nKVz8fCnr9tiXZC0mhmuvBlZ/oTft8Y78hGVJu8J
         bupg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255007; x=1798859807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1vfHAeZ5onN/8izccZ6zr7Oq0gnSiKpawdB0wuFDec=;
        b=xEmwJ4kJJimMrwGInYd5rpHeNHyJtAm4q+0/7vH4G2Ag9kT3hAmj5vc0RuQRbTDCTC
         W7a06qyXGSZkK+hTcmy5saz0kFpIFQhVMBQMu244ypa9gGxreIeDPiiJ7UX69Kg/H+fj
         KArGL1wgeZ0GH2sctOCL+tuks9DHefXGFNOgJ3zxriFyf1MnU3rCGK+X9FaKHkFQc+4+
         +VXJSQTlwKG/WwOE1Y7QhK8rXRfkWlEIxyqWzllGWdpnIlZUKITiCBaI1+UNg+6dk+in
         KE/Ay8KSxhRlDY4qF5YGdH3DgHgoFEej/5Ny8KCzLWeU56f/gnpcaIMyW9R07iVJAOW1
         0IFg==
X-Gm-Message-State: AB4q+uEbgLYGrR7M3hYgUGZRyz5rJSWACsNx7LAMlhHEMB4C29f3p14X
	P+1slE7UenoIR45GtuP99SuzAaBbx6bnexLvVDypCj9ET++KXZMIr8HyhusovKIw5NM=
X-Gm-Gg: AZFdTZdWrsz5fFgbQWhRab42KOJlQhm4dJ78M2uJpnlSoljS1F1xLm77/x2n2uqXHGS
	uy6sjllvse+x3sBBUDzDb0ezY8jdBB/fMPfVScHmie9BYTq9moC5Jjty3YMv7rn7rInw0hKpERd
	Ex/8/UCkggZbwEHE0S1XaAjDAOuz0UnYEyqk84fDBMbYP2IngtLdXkDX2Aoy1alyOHDV7EUiL8A
	KFCOyuTq982Zqsjo/M228vXjjMQ+yahbc7O2D+SkOacq9hUXmo8re7a+xTBZYKQ7D0Pg2ea36NV
	ws+O8G5Db6ciqvhw99T/s6U6PIlRHHrNHJEGDnsPym3j/VMroGCcTBT1dXl2lpgG40PFM+wFL+Q
	RhDkeWkhTagikhsUhOhLIZ1W3Kw9RjwHudQAJUGMbSa7+TRLUUMemL8TOGMimXLqXe/IpgnG26o
	PT4lvYSZhcx62y3UZsUnb8mdU3tSuTu486UJ1x/ERnVxqSIHEg/0QKFp003eGf5AjLBHebHexTP
	947JrYexaCr3a5bAFcuOKLghfyFY3ihU9YvPhbjbxwdO8duR1C6ncKmFfY6vCNbMfphh4VVBPjY
	cJVFpFLs8yq/JVY1WjY4JK93NOqpYJirLUZZsb7JwJb1NP9RE1NchXcd0I/ugZnrnTalnASrvTm
	dvWbTr8T6FWvUg9xnF180jCZWbQoQAkEF+XEHaepytIfz8GYbIBSHcFeh7g==
X-Received: by 2002:a05:6808:f05:b0:580:3422:3bdd with SMTP id 5614622812f47-589a2a2997bmr10474032b6e.11.1798255007676;
        Fri, 25 Dec 2026 19:16:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 4/4] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:16:38 +0000
Message-ID: <20261226031638.3146773-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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
[axboe: 6.6 has no io_net_kbuf_can_retry() in the retry conditions of
io_recvmsg() and io_recv(), only the io_net_retry() call changes]
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index ce0627f3fdb0..be21db4d6279 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -128,6 +128,18 @@ static bool io_net_retry(struct socket *sock, int flags)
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
@@ -912,7 +924,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			}
 			return ret;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
@@ -1012,7 +1024,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags)) {
+		if (ret > 0 && io_net_recv_retry(sock, flags)) {
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
-- 
2.55.0


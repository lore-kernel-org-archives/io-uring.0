Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254965;
	b=y/FjhjNoEsmpalBRlg93x/Cmh6o0ouYHJ5VsMt4u3xMH9gRQ08pUAb5RR9kABqgxPHAM
	 4+H7mMnHp624Ret9MgScKGPiSr3OOnT1LJO9CiKuHcB+PzIsYv8MG4pzkwSyrp+Pp+Hs1
	 7B0iHuHYYjlCbCASE4y5CY5tOWEKh5XzhGkdgIOr6yUefE5sCf0SNPUKgne7ANbsKXa67
	 Av0zuTar4MCg6oLYu4tIFJOifsihFi1GgjcJ6bs8Nray56OgjrLcWlKV+11K00lJGzpTJ
	 dBiR7+GRTHmQuIv5DkRHBmB9wmCUEYfkLbUgwNIYPHGIcQNdaX2inIgW1vY7u256AhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
	b=MT75A/pRNxGNzn2AcQ/rwfe9//w078i4rJTaFp1JJuksM84r2Fw/awIXHXQXXRYzKh9k
	 Dptruy5q2+/5IFwnQlt+9xP7v+Y/k85bzzgynGFKQuFNTWFv3cYcJNRBrb1N63XhJLnGh
	 u1aHFUrZKTAcjCa78s9VUCzCjKqdWdkTumxzZl6iVF2Srkobej2h3r8TVsCsyxLaSuA91
	 UsclrZauDhCxqYEButRRXFfQDc8AjKLJabjcl1kZ2ZWpubXyrM3xjK0vUq6lNEg2EZI4r
	 v1smFymeZEZZEalNoluf4qq3t4NmuABqaBMCzoEZmmilzt8UKUWW2qpn/W9d+NscB5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWfIFaSE;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768D2606A322
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWfIFaSE
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483a66818edso1970974fac.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254964; x=1798859764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
        b=sWfIFaSE+wnod+CgQpLcFyzqFBEh2AB8G3sqzIpO0lsbGRH5IkHJIWR95MgkFLI8zV
         VCt1sfow/aZimdMwVruxP9Iv5ljEEaVIdV2bSA68+peE7BTEmOip6DCQf8/sbnG4mh5m
         HZDnYoesCzgh44DrtaP6mIr2Enahivwhx8iJZdCRD5Dq59+l89rHd6J+5YBkKhIf+fMI
         RfIjlp1fA1IfszRiHP3gxoJRdp4WES6S9/6js85Qmn/d0JLQOcfy8QHXNHuuCP9/4vHW
         lupJxNLW9b4JMXEdcYPwfhfyxwJsB8J9N8MaBcViIWZaO5mXeS+8sVY2AlT1JGnEEq7J
         aYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254964; x=1798859764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNyJ9KIqj7miohkNXuc8F/WUO3VenefSu7cedD5xrtM=;
        b=Th/sEEaKWwVlYxP8RfK5WWy3aecpTGyxeBMP612lqc73nYOOKd0nbgAPF6pRXUqueL
         VI26o8mYDRJBaVa58nUXkoTRW/gQTQEX7sMN5XrSavhBd9VCivkRPqBFIz9JrDGFh9o7
         8QXb0bfmWFpOtrtPRE8rk7clTY7EOTBV5ZwJx/STofx51XttNTUOSk+0viOsfC7Wv73N
         3xdkwZj3xB9FdoXCb2n1toTKAMfZAT1v9KweL4ll+WIiUotB9hJnaODlNu1sJUbHWYSW
         EhvLMrs4wyD6WEzr4bi+n2RFJ8+KwQBuByqsK5CJ/LtqxWIeYCHgsQnWi5pAL+qNZqF6
         fTxg==
X-Gm-Message-State: AB4q+uGi45j3rwomdI6Z0APqU7MOdy3GytNGcLa2pCZw2T8FxEqmH8tH
	IDcaxG4MuGwx7O1dlcUSJH1jKP99axF8g+3a+rmVcxMqgA0gTT0mEyVEhtvYGNFLTxM=
X-Gm-Gg: AZFdTZd1b9+zCIUFZvqXLk+p8VKR34xRyb16m/nExmg+nGkm2kJj9x3hGp7rcp0CDtP
	ngC/aJ1bOhezFuNP9zB9l5fkKonqxk3eX+PLf1GYite6oW5NlCBtjMIRhxkrahvK/HcrR6hMNrB
	W5aygruUEIKYUyKa5Z7Z5GglwGQGNL4GwTe8io8F/kNIR8Tk+zkNK9dsMp1l6drUpUugXbC+k0D
	8MrTF8KjQpDjygCcE3aK8DHRb8RXb5zfZ15S1WDQH9JMlvObMj5xac/Qgq2RbShfjMqD4csCwiF
	m9TBaDckbP3qKU8qdDwjvBm2js+M0pieHUhyG8cHBkobv/uFYM9XYmth3yxYGar9BphyHnh5zBU
	RVT/GQ4ErJpmk93OzPhJAFj3vjGUWG6kMEyKfILw/7g77v7MXdO5xeJ/pIam7sXf23ijV8ZvJJU
	5SZAS7DW/G/D7eAlfz707ffilzCR0B2yXz/bXKmcBfHj5T0gcdofEyJ18yagVc9iXFU7g2imNTM
	pJIKUgc/aOPIuApM3ISI/roiXRSDptNeWMIS1JUU9+a3R06Rv6bpJ5jb8IweBQ2PzSU6GMq2vBN
	21uykKmyuxy5Ea5cOILMiMgeqriG+Lqh/yW/7NyYKKp4rxe71wulsCfwR76pgLWy8Fuys/vIB+u
	SLh2sJB7UO0R3CqnOWjIyKUEKNGOWRFAVKAenLFMGk8VitcbBDbkWpPmJRml60ihujqXGN42Ghh
	R5+C4=
X-Received: by 2002:a05:6870:5cce:b0:494:a340:b2b5 with SMTP id 586e51a60fabf-51a76637b5amr12247075fac.15.1798254964428;
        Fri, 25 Dec 2026 19:16:04 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 17/17] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:15:19 +0000
Message-ID: <20261226031519.3145372-18-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 8dd38bdf331b..090b9d52fcda 100644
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
@@ -1124,7 +1136,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1285,7 +1297,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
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


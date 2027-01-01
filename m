Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833819;
	b=SEZtXqQeXctVRCRxlXs8R1TwURcfMaDj3dzMUvYVxcuK76uAgPnTQmgcUJWupsveDKb+
	 ao/J2ecfDPFQ2Jmu/JJ1fmEQhh3noCL/jEL6NvtYdlHYC+gz8JywbKUU92BXYsAZKo6HZ
	 Va+5rsVX5PEXp8+HMcn921yV1S1CKcm99T8dGKsNC/ROXr4e/tNTJN0Gr0XUqaijuFVvF
	 89BIjVTD/eZ5OO4qrfTGfxxFoFLusv2/pOW1d0KI6Tf7ThdxePOidSkls1LUFKDcJqhA+
	 1O+EqaivC7g8Enk35Ux2eCB3RmWi/20tUSdKlO48HMGW+w3KlRatAlq000iLOX9gS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5GqP0/YNXXF35XtCZaxc8GyHzCn023lg4p/bc7Gi9+4=;
	b=XCTY/XwudKhD9kqsi3DwF0I+S6xpBC/U34z8VroBRXgyNTczUY+E4Uela0ilZARAMH2G
	 Vh4z+OczCljjFrkaudxxBLP3V18dtYQK93HIQRn+Z8+vMsUDP8/2WHgbUYSwA9XQjqsGy
	 Rutj+YfQZu0p8gwyL6YziKpJgcxJ9IDxDkZ4uotVOwZs9zuHv97TU/mau2EAvUZeIB0/E
	 lf3WrBoPhST5EVBwivRZQ2yOwbQNDYDBa9fJNVS+GR7sQdJCKgyIcJir0xpB1lQiUCPcV
	 CuajKnNkqDQ0eE77sSa+eHfoBTgeq76NVJCecE54UTORvq+RJadekjNZIOjyzO927WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EjvAi1aZ;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A359606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A359606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EjvAi1aZ
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-58640fc199eso3329707b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833818; x=1799438618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GqP0/YNXXF35XtCZaxc8GyHzCn023lg4p/bc7Gi9+4=;
        b=EjvAi1aZY4WlfstIWIToSHUaQIwSoGLFR5XkN1b8rg6CcqKjqFK/nN4um7Ue7ALaz+
         aVZ4RiX4S9eNk4tUrFgWJdZT/Ip+kmCpwCITFm3Fc2owMHyNm3dOgu2WpMvWZXpnoc9V
         LcCnujeLLh7l7CHgUDGr00y9oX9lzRFKCcbTr1MI4q9/9/G99n6w0UZ2JYyF8C0iTy3z
         H6s0ZNqdTJvEhlkfK39Kv8R9PCfT2hhuY7XoJN3HTDeFNj2iyzAPnkGUtgmW7MX4KhhU
         FhnVJe7Gzpq0HXQTGKSGZdFIIwIwY2Rm52st21l52zHW2TUUfecIU+ESmNCenyYt9h7b
         QxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833818; x=1799438618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GqP0/YNXXF35XtCZaxc8GyHzCn023lg4p/bc7Gi9+4=;
        b=HTB6L+pOmXDQv1d+Q7+xe23lMYme12JGDKc+jaV3elIvhIM7ep7iXxSDL9penL6+sD
         ZofExGKhaAdi76dIPkGXErGgmjA2AFvrBnYNo9GRoMG2LqaPyPvPmt3DnhAxm++06Hy6
         /8zzDsF8CfgEIJJlUf5E8v0/v39C/AMcTdu1lKEqttNg4xfUOsVWhyHwMz928BmFnUuI
         vSxNV+4Dpd6ANuv52oejs4qBj2u04bSOsZlAo67DE7REeLUdqHu+E4asfcg3ZJF5xcor
         W7K76bSESLLr+AvzbcA49G73n+1oaFkmqFr/QH7P3e2urHv2o0O2wOtqIzOh6TbhJEFx
         TyWw==
X-Gm-Message-State: AB4q+uH9VE8MmPeSRiwoaIB42KusRErRNmc3d4GyaS88sJQ0KSRwJNPV
	5hg/rNULwQ3BjsWUMR89nwTQMeAA01Wy+jXcLW9CWw+y6FHmWVTJDU3WJJIgn4W6W6g=
X-Gm-Gg: AZFdTZdhWHRlWD1T21dWxgv08vZKAtU/8XqKBKASNY/Y1z14fhWvvd/U0KcSnsv+BIO
	42OQoFRPPfZPOMckYng/cDizVFaRSnaifEXN2N6AM90iVVh2XKuipDjl3TNB6uDE/2Q1ZinvYsX
	B2svxbL5ZrVLOKbzvjpfRMiInY6Xsbd9R9oO5mMoxFD/0YWZYd2xg/FCcLi2rsVHHghF4PGeJLe
	HBlASUwdl+JwIrdU4RklugCQKGoendsXLv78P5/E0lsY8rYJWEBezmlhiL/1Shk8jhaEuZ2RmRD
	JPRdQ4pk7Xo1o1haCRgU6/T+1JIWCUfBLd5UoLX3PMHYJNGBfYbI52yvtdb5Yg86+Uki0++yv+Z
	WUZGrYqrM5RPHEFL3iqEGIEvMzaCdpb1FtWdWGGldOhWh3xmCFJ4ey5UXhLW4vJVRLMgS1rt3zc
	oQHuX0WAqXat3k6TMjgKvEEkXYs6KWXESjn1ptaMkEUDegGAgWZDq1RjWPxQVAURC3M9TC9idbg
	+pxgD8ipEmvZwerhGQnLUS3eUK0zDIxyVte/BDEDUCNopLv4C2A71DJH8fRZ1MPQDCfiY4j4ELU
	inCjNl5YpXRsXN+wzF7y+zPiWP/pPXJIh/neYLCmVfJ+TK5J1r7jLYmx82ZSkRGK7mmyUthyzFu
	8nuC+lQnf8sPokmwn3bSgCtlaljLA9eXM4atX+tFIsfth2Pv9nn/qN+sD9Q==
X-Received: by 2002:a05:6808:130a:b0:55e:fa63:7001 with SMTP id 5614622812f47-5899d9d13c5mr30989849b6e.36.1798833818356;
        Fri, 01 Jan 2027 12:03:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 10/10] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:03:18 +0000
Message-ID: <20270101200318.2874063-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

Commit eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a upstream.

With MSG_TRUNC, TCP, MPTCP and SMC discard the data instead of copying it
and don't advance the iterator. If such a receive also has MSG_WAITALL set
and comes up short, the retry uses the iterator as it is and asks for the
full length again, not just for the missing bytes. It discards data beyond
the requested length, and if there isn't enough of that, the request
doesn't complete.

With 4 bytes queued, 6 more sent 50 ms later and a length of 8:

  recv(2)               returns 8, 2 bytes left in the socket
  IORING_OP_RECV        doesn't complete, 0 bytes left in the socket

Advance the iterator before the retry if the protocol didn't. This doesn't
change receives that copy the data, as the iterator is then already where
it should be. AF_UNIX and AF_VSOCK stream sockets do that even with
MSG_TRUNC.

IORING_OP_RECVMSG has had this problem since the retry was added.
IORING_OP_RECV got it when it began to keep the iterator across retries.
Before that, each retry set it up again with the remaining length.

No application is known to be affected.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Fixes: 4a3223f7bfda ("io_uring/net: switch io_recv() to using io_async_msghdr")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-2-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 5df8d6d3b8fc..e6f42fe048d8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -153,6 +153,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM;
 }
 
+/*
+ * With MSG_TRUNC, protocols like TCP discard the data rather than copy it, and
+ * leave the iter where it was. Advance it for them, so that a retry asks only
+ * for the bytes that are still missing.
+ */
+static void io_net_recv_advance(struct io_async_msghdr *kmsg, size_t missing)
+{
+	size_t count = iov_iter_count(&kmsg->msg.msg_iter);
+
+	if (count > missing)
+		iov_iter_advance(&kmsg->msg.msg_iter, count - missing);
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->free_iov) {
@@ -1145,6 +1158,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1297,6 +1311,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833885;
	b=dy0GUPEmOpFbC9yMi0IRzoLjyduKRlljCje4FKHk6O1EQeY1M3uMpfKlnw+/vaJuSS2s
	 TKQKgp2dPN/Alm/FrujOBbVJbtTPtFN3/Huvw4d0duG5KmhpnozXRebr9LnB0HGmOMLTQ
	 Sh78qHZXq5Ww+EnUH200NEpOjvvGJXwYwGtk8uz+mkJbAG1rFGb7HH01VH8L3/YRD0B+n
	 rZ9vOQhnzmpV+7dzYauJCbYBdEK8S0Lxj8TlICHyMXemqGnLurCAK1QnNRkwAnNEF9yJm
	 SNdmCLcfwhWIDuZhhMTmDvwLljMfbXIm0/28SqMsL8qO7HanZvM9AAezN2+Dz1bPeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
	b=ltNBSra8DwQXokVnCAn6KVGwr442ANvnnFW0q9kqf4uVAyDNOzbPIWTrjS5axl6/gEpu
	 qGEJybr6WPPX2rqXECt5tQAIMZum7RCl7xPxYSeaZQRKsYYArDXzALqLoVtQNmLjOOEeW
	 8CuTL2GjP2PlMStQKi/92XmryM8RP73/2WBTG+sDPzX8p2n2odl1YEjs3AigQNNP29BGK
	 a5ShSD/VTEc1WPNn2sR8fpJ8RyZc3rFzg2TNLP0SAR+NVDMxmDweh0DAajSIYYUMl2z/H
	 JdSpRQiwvRg6X1I1SCQWBSkNYJ8Ptut8JhOXLQ0eHeYDiZcvV8sTlpydLePHOgn547w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vQfsPiry;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B665606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B665606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vQfsPiry
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-868a75292c3so117354a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833883; x=1799438683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
        b=vQfsPiry7VlygrHgkF65lwizbPBq0IoNbTLGI0fmLTqMfJYRXPJgawYZVxvwA9E5ai
         odY6YH4BhErGdrSi/l99ZldN5mlJUignswMtzOw+/buL7zk3KZva5TZ6GxoevNppPeKO
         cZ3IkxaVwy3ZLt4WbH2Lk89OdxQ7Y8QEXR4xFTvfL3oeIx8JrGa4vKUdbfF3LizRUfVG
         IH5kOIVNbelau3VMvCp7o6uyRwT1GGn6oS97zLIPSVeuEntE97cKhSWtpLHfz35r35YR
         xQHX0PCwCASUxnxTuRGkBXxnwRNhch+fsANBQqiunrc+pd+3sHKRci31+J+FcrsMzcmM
         AoDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833883; x=1799438683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQLPeY6upmy2i3riFUz5yyIjcu6zEb4XL0HLCbRJaBI=;
        b=jCppo1SqfJa1OpD3b3VyCDHUuLTs8pziwPsQ4hmOuf6Ey6HvfffffamnMKb9kUwvFi
         lEwqbe4UIg015HM8pPfUMj/OtFt5OIprgfB2eykUyExfBwVR1HNRUtrv1ihDqTPD5B3i
         xG353QSkPpz/1AsTJGXryvgY+Icd4B/G/2lHodORq576DHtwifzI14s7v5UFfizlHcrs
         2LdzH4ChosFqbwZ3t8JI5pFEY9lMgbebfkWfN1Mx3Z5QDdhnh64xePE+HofxE/ntheoD
         2gDboRo5k67Di91PmJFubJISR4XYrhmYE/abubcqs6McmpRY4Vq3Qr3EGJzicxxuB/Gy
         eydg==
X-Gm-Message-State: AB4q+uEVI9n9IfGrbGuKgHR8cbZBws7lryYA2RgRsHTC8GWAdXWIfSth
	3+LARJZmMMO6tRjlU4LySekPiguvgbv2JXAmqr+M7RXLO1zKYdjrg409amLNCdRyATrUo1sDPC8
	yR6J77WM=
X-Gm-Gg: AZFdTZc7JC1yHCqzGIeEXymHggZkZXisvm1kxOHIc0unMynH3nCYnX98WEfxMd561bJ
	XpMA4Vu4TtY278HkdZdZYQ/WueGKtuqbwJLsFdcYdrDvgHJZyJMHgpqBf57wonNoEpEdWcHeVZ0
	aVPOCArM/+/ZDf3ycS3elUGcfosLtLZ+5/vcAdIsC4NupTPTX2Gsqxkmw0DxW8ros70PkYWGZ0q
	bGVin3Lf8V6UYduAp/Gh9EuYAtaAbo8Psjs+qx1IGcV/2Lg/bcLfGuRAbbO7cgg4dQuiqvJ6U6W
	8Xi+hjpZJ9TqjCcaWJwK54Zd7EyGucKL2baINIB0ioG2zdoXDXCVPXIO00NeWZLzkG7LwOwCUd2
	OjQ9GQbCHZ51FT1y3vXac7AQAMlLIM2hz6dk525KxEx9ze9FAAbh1UUj+nDzM9IVBDHry43eJRn
	Rh/j1/u6HDc4wybPo/kBUb6ggJxMbdTG+JvqBmDR2UiHQcNh7GLIIU27+QSH/Bsg9LUuMUKaxZI
	Y5PDW6MWULLOi4/cpL0pkr7k+nfBfOa8NUVLEAshteWG7lmiyFZsWYWf6pv7AX8MbQn2lU593U+
	YHnsSQnQ2AdZ+uoyZpGetGjV2u+Q3HKRXyy3S9mW3I3suAkgL9eNzG5fomavq+1OV23EQjraVJa
	TOpwO/FZb/2kVkzFmi6LybN19efEuELt/5+lD+laFEgiAB0ptut9aJ03xZA==
X-Received: by 2002:a05:6830:680e:b0:868:8a66:7e87 with SMTP id 46e09a7af769-8688a6684bdmr6453820a34.16.1798833883361;
        Fri, 01 Jan 2027 12:04:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 18/18] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:04:10 +0000
Message-ID: <20270101200410.2880912-19-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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
index 577fe7921ab7..9d23e78f904d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -179,6 +179,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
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
 	if (kmsg->vec.iovec)
@@ -1153,6 +1166,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1326,6 +1340,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833875;
	b=ly/XJmp5gyWJuiOnmW8oN1wRr8lmfq18ckjrckDpwoP8xWZHPDCJ9DcuExM8+9pwON9N
	 Qk+dMaWk+SVFaQAyEsSd4oOMVfbWq2mdOL+BBtMsG/zo5HWWAXMRAEdoXyG8NfPmfP1nL
	 ASSYWMzlJ9xS9sGkXCdgfQub8fvWhwof7T2qQY+TR+ucqF5H7JKxJXEF+MXZ3rKHfTWnS
	 skQkySxcLzUyD4Y3Vg2Eop+7V/okR3Dm2emAXz+jGuf4H+ZQAQi9eMG6XFK4NcUc1vaqJ
	 /R8KTgVMpTi9Z+lnsxWwyDgcEjMDZkJ5zN7v7Ti+EsOF0rgDr+d6in44y6ODrNPbDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
	b=Un+qTZc4DWvUD1w9w8V4s+Ld4Gwpoe3UT1OUeNudTFun2TRmb4tTby8BBlSmiqnQY6E4
	 Cu4FuKk0RGn94kBUFMJq/0KBZYbCdCxNPkZjqUjxkPRIjp74j7ibYBIi0hR/+/vFQzRep
	 3jupq3VIOMrH54NSSf5+Dr/Mi40uI1Dl1lzs/2fKzRe6VUfbOPSHfxpT0hKfWR41C6Pac
	 4S+2w30UDF6gpWenkEnAVluubyNRApalZaOSsWmsQcNEVQR5Wx9aHjT7NlBzkry9RTrGY
	 5HP+OSilSm3D4lwcVatt2Ebcl/uO2kZmaFbNSv92PuIr4ZdqI/BWZ8rlkm8OU+E7IVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IO5LMdFk;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB54F606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB54F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IO5LMdFk
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8654be80da9so6921069a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833874; x=1799438674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
        b=IO5LMdFkF6M9J+SA98fAiCFFHYAkNX/z7VURJKOCiVJU8sI3EfTiUWgCuhVYy1S5aJ
         smc/Ilzfh+uKvxXcLpJEAdUNwG5RbqMXEEwNW6LB4VU41MkouwNtNviEGJg4vv0ZrPHC
         9kBTywDcjDErhGdOqlmdoHAAnuZxPHe9DM+Ie8p5tt2w8DgP6w5e99mBRW38l0E7Ud2K
         TcWq01zRgUWK2fqT2jz3j3R7v9vAKzRFlLNC0oTrfyGKk3LRvOz2uScuqSA4aR1GbAxC
         SpqrCx1WQDHJHQA23Y272VIVlcJ1hxymqD8a87op4v9+XH6EWvHNveDL+NKAA6kJNiGd
         /Blw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833874; x=1799438674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wq4iuFq7neVgnMND9Ej4I7vr35KPNMIoBYEjN5xoPos=;
        b=rL7HScQYkV5oUmKfflpe8Ow+xEbGBudPs4y2b61wnZg6CP6EgfBhzfBOulG7nPARYM
         9H4tTzjwRNsz7N/+LQoFRpwk0N0Vg8aiHrg5/4URwTB2RPHF1rul8VYo0IbBkfc9JBhN
         iu1F47chYWOmTx6jTz4Fi43L6Spx4XVOl+CBGcZdVnQYQX4soaF6ex87WrjDomhpOIvY
         o4Bhg2LXRClBw0K7LVK1Qi6TTC4oBiFAR5nQSUYzWTG6fL9gDfcjXcF4OzowJy0b6C9H
         peWuMLo9lzwtbzam7pJ2IFc3vpqJLKnNtV610Y0gPnHRu7aZAWXYnP2sTAXQscURnMno
         IG8g==
X-Gm-Message-State: AB4q+uGkV3DulLOpfIq82ZIGMXnlWas0NlaICZv/CmhDfCt7C7pep7Ly
	inJQ2pJyDd43ZIv10E5ckc0PMd6/hOnl6HDWduB5H5L2uCiEQ+t6G/lzzbA5uJkoa5AJeuXLTWd
	4o/AfSb4=
X-Gm-Gg: AZFdTZemXOlGEY3B3Dc+yTOobw+vtqj4AUR/hEtEQdhETyjyJiykviTzlavHR2AM7Ty
	dphD+xTwQiUItzJ4WziFXREjjSao62Mmw+ZAsCk+LoRhDbbADSXvsSVVr91J7b1OY4eI436tU9s
	EF+LSS26wgQOKQvYwWAivSixpvvfocKyNjdK8I3ity/8DczE/n0r/IgG7VsvaFgZSTh3Xv5lBRH
	vyUbaTZZ1xo8KnE+2LogIr5NgX3rmLZRa0oO6ngWmSzH4M7Bc/JbpDHNNXH7NwOAHRF92Y60HFB
	8uNVJc8IaJa0n7wtDU6h6bk2kK6prRqZz1JCA6L9w1RdLmCfDNmdM35tZvxRZLjRYgGM+Mmdzwj
	mxOvcHutxjJLMJ2XFvcnCPMtZB0adhiexeIbT8mBlr7SdBWXvUPgqSjC8Go2+DcEdKeyZDs9we6
	eJTmORODFbpjmzXUio4u08iowMZLPRg4ltIJHa5osgmrvUft7K+U6Mz2I6Zh/07IUqijd/f6n+f
	J0mL7dNhJwZY584tSZQQA8l2q5lKJVMIR8dTB4A9rIDOuZhHdiQdAH9L1OfHvrsmlcIkOVFodm2
	5q38uI1vSpjZDhUxw81WqwE6Wl2uyQ8R6O3rPWsRWoHNJNIhV1Drq8SNNmaXpr3dtBRnzAd/cgF
	2Ds6JYSuLe9GMQq/wKtXkcbEn/k1VLPCdwnAlEv/dRyn95t6NFIdGdenIgw==
X-Received: by 2002:a05:6820:a294:10b0:71d:fe7a:6236 with SMTP id 006d021491bc7-73ac74eae28mr16435006eaf.67.1798833873762;
        Fri, 01 Jan 2027 12:04:33 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/18] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:04:04 +0000
Message-ID: <20270101200410.2880912-13-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 10543a431d9c..de216a30d045 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -429,7 +429,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -863,7 +864,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0


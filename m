Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023751;
	b=xsWtwxeL3aanU+NJIRwKDQwG9vcujDLKCRDo1Hrsfz/QTv2fom5A7wALIJl1zHlEAt3w
	 eYsYZyRT7BA1Pv23Cv71kprxblXBTQYzfz/Zl3zsboJ1PFFbCUVA0+okNVLgPDo+MpKbx
	 pz72y+xqsMdk3NUQlW1ShFpbUd3EivzLzmawXkz7qoWPjiYvB1esPm8ERWR+C+KIEviQT
	 3jFY0fETwV+X6D9s+nITeYDhv0lawkZOkkmFshNM4yGgUI5m605Cwr9gTPzfzW3T6vlZ3
	 BJ+T4ixzVLMrrrTueu2Csi+GKRsbdtxmHadEKhh3hb8ETmkBu9MEglooAGAoZHhsCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
	b=QCimUXtQdXiUrhMTmC2f5xHHOH8hlWIsRaGGh3RCnAyyJkVzFldwEmZwTymwVlknGiE2
	 XzhBjygvp4834hdB0eFivYZzGT+kNsHOD2xDqfoIWZ/V1Z7FmXQB3lbTv7kKUfoBzl8FM
	 fx2zOlG1/HmGcj8Dl9ur9AyzXSap0ReXLCkZdEo34kVn/7oY1ZLC97/jOKc8nVX8AlDkD
	 jPWXCPDEgWxUys40WAcTIBjuzYiLP5wxkF6XXSPI8zdf8CWYvrY3g11OLpEQI4Z8CtQbi
	 SM8gGS86hiPNrFrezl1bZ0HVUfriiuBRSusxQYOdLR7iR2E49rRyrzAClXjPl/lRfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osqoe31X;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6898606A320
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 07:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6898606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osqoe31X
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f037bc348dso79518565ad.0
        for <io-uring@vger.kernel.org>; Sun, 29 Nov 2026 23:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023750; x=1796628550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
        b=osqoe31XmAhHJ58aDT8m2XmAJcxsu+wXkUPM+c/uYrA6ZhBav2Vkg5+EFfGabaqaMb
         TTkdnYyUCLt9B0PlX6nVMdr9pFwPjW86zYqrxbE/rOA56VOpTP4fN5JVqQrWSG+JdriC
         tQ5jhTokBI7CPvN4SHDC86xHe32qSw3TxeAAq+w/hxIS4TdcHtJ0WRsHAlHBu7rjDL7d
         icxKy+YvY0WbddHs/+sLw/W7cTunhseC/nZOvTOqqIVbsga+lnhJJ2b5Hxz1hoqLxBQQ
         +UK0uLakmLLc9+1F5bDc1evxS/U64KFK9VzYv3TfJ7502BuLw+X0ScwafKdftslHVEV6
         cw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023750; x=1796628550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itDnT2AufSzDRAbWQLuHNrYEQhUapYEjGJNFGixX3vE=;
        b=SihPKjNhdf1bczUkPAn2hu54LlSK3/sCtUMYzATe/sTsD6YXmPO8PRKM/Yy8W8DW4A
         OFP9qn2RAmYT5W9zcuWAlZD8SaMDScSQWXjYTPLcK0wOykJVtuVDW/4NTEdkr6WnCXMh
         v0l+WrzbvMZKVBJla5pSYwmh0MGzc++r2hKklufvAp6Br0SuLfRT9fLx9gp26ZW/fLOn
         RlO0rwoQEw6SMC88FFlVKYmdy5/o4TaAYWy48RW6tQ1sczzpmKEaS8UQV41m9aDTX5O1
         UMdXCdkE5Gm0MeUGL/BiY3kVdWE7ZBHqYsKz1aPWqYpg7/N41VS2QyRpAMeBtiPVjPkQ
         D7cg==
X-Gm-Message-State: APuU4Z8hr1I4SXdIfarqVqIB9WKEk9yUpxsOSqrre0uH315TwkfGiF6n
	79vogJpfiLx/eKn0fJbWVpQxNwTiSdiyenYchakfnOTPWPSk/gpkHYz2
X-Gm-Gg: AZFdTZcJx2buZzGGqn4x6nl7Yf3h0LztY5zav/WBVfXrg583KffOzQNQS+/8/+vss07
	ybQIDV9aejVz0MXSkgCoJeV2NgimvmW4/MoDozRGDzmF5F7KlYRjsuapmMbZsiybw2h6YKIB1bC
	nMWoqeUtBANSV9UQ8ho51WOgy60RIfKRbXLzuWuLoxxN4fk3lWUH7S0Eek2UB7MY+oHxwfTR9uH
	ZkRRNpZbKrQOmW5+AP9j9ijU44RZFMJqIbzEKwg6fNvJwH8eobdQfdK1tMVP86bch6qwuoWqXNZ
	32K8rX9k1JKkUodt3QCoyxvJRxNiTD80KUYr9QjO4DlX4Vvyx9Z6200jlz0G8z7dS1YktZ4TLxD
	GO+UHvptuxj0xaKDmZr0nPsXXjlvbSh8fNoL4+Us0fcNEc58dGMTcwk8rxyF60sHxDOVMokCh9H
	Zj8D2mLZuBzGETjBmwtYoM3gcTLYbUN/5OYwCE0lQEnstU76tZa7bKl8XPw4/zkzEWyw0u40XaB
	dslHY7wY2eKLF3mwPC4s3l/159gqtfODNpXIsovg4Thm9B/sW64oZrdjbp2DKzukzrlMqvToqrN
	zgJRlmBNZIbxGyWi3jC3SoothG5Lt+KM5P0zBGbkNJqIc8uzxI6k
X-Received: by 2002:a17:903:a8b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f042b6ef73mr330952395ad.27.1796023749929;
        Sun, 29 Nov 2026 23:29:09 -0800 (PST)
Received: from n37-098-250 ([121.30.196.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04ed9620esm155304885ad.26.2026.11.29.23.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:29:09 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: axboe@kernel.dk,
	asml.silence@gmail.com
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 2/2] io_uring/rw: honour RWF_NOWAIT when a dma-buf map is missing
Date: Mon, 30 Nov 2026 15:28:37 +0800
Message-Id: <20261130072837.4191677-2-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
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

From: Diangang Li <lidiangang@bytedance.com>

On nonblocking issue, io_attach_dmabuf_map() returns -EAGAIN if no map is
available. This happens before io_rw_init_file() sets REQ_F_NOWAIT, so
an RWF_NOWAIT request is punted to io-wq and can block instead of
completing with -EAGAIN.

Set REQ_F_NOWAIT on this path to prevent the retry. Requests issued
directly from io-wq can still create the map in blocking mode.

Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
Assisted-by: LLM
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 io_uring/rw.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/rw.c b/io_uring/rw.c
index 3ecb842147a4..6e4e8fbc9ff1 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -368,8 +368,16 @@ static int io_init_rw_fixed(struct io_kiocb *req, unsigned int issue_flags,
 	}
 
 	ret = io_attach_dmabuf_map(req, &io->iter, issue_flags);
-	if (ret)
+	if (unlikely(ret)) {
+		/*
+		 * This runs before io_rw_init_file() sets REQ_F_NOWAIT. Set it
+		 * here for RWF_NOWAIT, or -EAGAIN for a map that doesn't exist
+		 * yet punts the request to io-wq, where it will block.
+		 */
+		if (ret == -EAGAIN && (rw->flags & RWF_NOWAIT))
+			io_req_set_flags(req, REQ_F_NOWAIT);
 		return ret;
+	}
 	return 0;
 }
 
-- 
2.39.5



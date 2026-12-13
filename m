Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199433;
	b=mnX1xIz+Fm/kKGr//apQDLtM9+LZwBrLmST7AQ8BDuvENjkCE7GrggJp7U45lCdT212b
	 wRxTKwCGVK9IP0BCIZS3a6GAIHjNcC5htL9TRwByZX+suqjcAYqbul2D2amr1n3p7TPOr
	 zf+mwJELX5++rwW42QidY/jzd7YbkSJh/U1LVJYzWR073buA6jLXSzXUAdc9kN8/SNPw0
	 4Hg/pZ8h0VyhTVj/nTW9/tRllHxgjP79pKw619R/2NpImiEAADHzKPDHXz6ixM/T7fCkq
	 td6O0tSQfWdyU5O0S8SkAzJ+CFjIJgr2aoSLuCAvmFR4ZQjb66/20C0Lt1lwZ7b7K6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
	b=sdq8UdyMFZwksCqHqH6yA9bGP9YqrMf1BMN41JG01wejO5blxafvTsj32szwyc9gsgoi
	 KvUmgOzWRkpreXOVsiPeUZnmFITangGLJqdJm2uNqQPRUDnyWCMZYbUCu2Z9ybooFd1Ww
	 ns9K9AhzjqhdYg1GX0hjStT3gDRLc2gwmhJkcz7Lu3o8ME5sMmVhi/J8bgjPFfHT0PTaU
	 JGXjufb+JtLsWMq9zVSs5CJc6RocIMurk5A7UcYMZSN8SEI1WitTBrpNU+WBmc2xH0UXl
	 LPcUWpHbQW8wPVglZfDOYIttaVvGjPKLDy2IQfYQjSF9jM03KG6LGTeH9RV8VSW0KWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b7jRdgaf;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074EA606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b7jRdgaf
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b190cdc9feso1652711b6e.0
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199431; x=1797804231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
        b=b7jRdgafK6o/AM8xdoFG+0+M5rAbxtR2xPgXpzKxVg0tDsaVQfNx+tqgRvps0yNhU+
         EBRUmcbcIPsGCJd9ECkrh2bXherXQuWQV5dOJxo9XTkduq2wwxYzboYrYciLSUmqMBef
         gUn/bhD7dc+qd7u8LqfnQctElJJGL9/TyvOi4oP+DM24Awud63aqLdOMTHNpOtItEWt0
         bTiet4vKXJl0509JBCiAk2JmHqK409SuGB6sYsdWq7xjpZcJ8yTIIos1GB+gjDBjYUHO
         gHGrYzNPk80/nLk0tADTxi5fIQXRjd7XPsH08I3mSbEIsxPNHugnSt1pySWvT3lL78V7
         NBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199431; x=1797804231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
        b=eXeabD75459zAi/z1dwlqAoL/3BQDEwFt3KR+6KPmfXXEXB4o0g6F0TfiZXEyDXzFd
         lXoX6in27sc6fuelaPHWNcLiOe2LUrlI6Tg1yCkJO4cHL1t82hc4J8IZCEfLg9BeZDBO
         J51YXlI3mCltLYYSv2D2GSs7fVOTLt7A93fzvn8vsfhwcrtX8+BIZQ1rvqtHJLZrF3WT
         u4OIYpQ9l98+KHXPPJF6mmeeuKODwD84GsqEvN0IqB/XnsR8DgW7AzxcJ2pEDa0vwz6G
         IG6cn7lX1iUlI8jCGlnoYw42C2n+4KvWi4w2OBbRNcBSQPxlslsPVxeuGOU2rJV4xsW0
         i32g==
X-Gm-Message-State: APuU4Z89kdZ6kE/NbrYouYGpTVcVDDHnMb1hJkjMvjRTu9fMj0RntAIX
	/zQ+qJWuEML2RlqjJzMh9qQpsrPofbjq4/m+gh177XAiXOB0wrnow3iss3PydsGRzKA=
X-Gm-Gg: AZFdTZd0AJLdAb199RcC4R8JQ5So3/Yl4D0l7HWOqg1XNoeqbKevCSgCXmJPQQYPYlA
	vEA+7rc4U3GLGroWEFseeFLwNYPnNF3bJUGigThzcJYefvAds9THmtUwQ3jdRCIbtc+zi0/d+yc
	m2x2pYFgDx7/9Y7BcfnJNRrLPe79f2zvEp68+trOCOdvHa51hOkhd/3JIfz8eLZFlCmktFNvfer
	WS5Rf9/nMKK0nE8gRJyIQRWuTR5w4OPg9truhwFuzLCvpxdim5h3IWSDA6fDNxyPWbvNyDw0Dko
	tbl5z4E0sE6c4lcvtj8Pv5n3adlRZ0hTkLIx3zy+ri1h5iGyQVFXQ/MIJ0/4ugOSRfRLb6PkYDX
	wKkuCKYbk0gn7kbe7dpYbLubI1wc6RWluqnCh7xiemcaGvPQx7L6F7+dqaw328cwe0E/R+XvkXZ
	5K20Txth51cMJvZNEJxNXhikSv0dW+TzbLOYIu7TIuWHahkEIHyfvCKs/qVcsUjmaOkxHp/y3x0
	h+iVLWg5tTra3LR0IKXlE3csQwIY0UpJfSyKGyAS5dVqd3iTzGXOBOtR4okr6D2sfw3NBZM2Upl
	IzcYSioerCA/IsRoJKn5EZVKIyXEVJcmPDCSIxhFsegiAigLE8mCJdnWywrF5cb0Eka+3P2iyl3
	jiUwFgV03efTVwn6ffi8NV4yhI7MWJw/mv0vg
X-Received: by 2002:a05:6808:2220:b0:55c:844:9904 with SMTP id 5614622812f47-57fe99c3a6cmr6514211b6e.17.1797199430993;
        Sun, 13 Dec 2026 14:03:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f71esm4293822b6e.8.2026.12.13.14.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 0/1] io_uring fixes for 6.6-stable
Date: Sun, 13 Dec 2026 22:03:47 +0000
Message-ID: <20261213220348.2621347-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi Greg,

Here is 1 io_uring fix for 6.6-stable. It went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The patch applies on top of v6.6.164 plus queue-6.6 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.6.164 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.6.164, and v6.6.164
plus the io_uring patches in queue-6.6 and this one. The patched kernel
fails exactly the tests that v6.6.164 fails (napi-test times out;
io-wq-unused-exit, send-zerocopy and timestamp fail), all from the test
environment. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.6.164 plus queue-6.6
plus this patch.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Jens Axboe (1):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop

 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

-- 
2.55.0


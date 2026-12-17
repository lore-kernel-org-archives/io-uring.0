Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513396;
	b=bWY/a/RLJ/A6yUCc2mjAqFdS49srkTFxyYOShpCrXABjhti/0O2NgcCFGZazlQlwmtaW
	 IKPcNzNg19vPrGwkcUm9LmXDGPMD5VLNp+233MkPmGHIlQx0olypQsVvK40KDCwc1B/2i
	 9N46g8wLSePRVPSi0hPF+9wZhdTXnerLYbpvs9W2CLKctnMf9rY/u7Em5w+AsYAR+qXrF
	 i40qVmpOUEKz71dIVkHfzvf/QH9WNHNliypkSFq5NWCzfxd/HbaWeMw/oHnPwtHvq+bVj
	 PrPnt2Fp6NUTijI/g8cT4Q+Q/9a2euFhmcAqXSaq0I15lM/hnLqSgLIiNawPB0/QJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AiXCgDKS7IByMqb8dDlB04icWN+NfhGCdyg+K30Ig18=;
	b=C1alI0ERHlmQV7e1hg1xlGIaIRWogPgXSrR7w3bmFc0jGzpgePaKhBqInW62PZfjvnE2
	 sM79lRZDzQwBBcaxspSXBzhpJ064NYF8UI7bt/nEGEu6mDWN/5AiokuBOqWcqb2+z9uEQ
	 IurqmiWeOIxSiEDblLZXQ3XN5Tbt2VyNAIUcvYcltebNQpnkYdRopurQSzp5yl4SxKYBo
	 d0QWtcerxk8Gln51lD1YfujUjOvZNQ7F8g/xhErHBREgTGHUmMLB+hgYY6vcLb8Lib9DF
	 tc6CaEIAMG6UTUVz4DWQHYJXjv5GTAJTuuSuzAfYy0gAsbGdbg/WBwt+uRVeJmXj8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ADUR6sJl;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F02E606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 13:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F02E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ADUR6sJl
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389abda70cbso1002721eec.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 05:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797513395; x=1798118195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiXCgDKS7IByMqb8dDlB04icWN+NfhGCdyg+K30Ig18=;
        b=ADUR6sJlLE8rSEM8geFgctQRPkQ4ErrwxnBeHMmwtG09zxupivI1mdJAhxGPHiCpAC
         6YwV+QAQqe7EgUi7zntWXrn8W4GEGr5t/R+NMNBKq80aR3LyBe7nMi1WxP10p0vKiqG1
         p6MX5BXk9Dgp9ZIJxZbg9EhwsQi6+g5ruRzvh+X3CucIUKaML7P1lveMlf27ycuiiwAE
         tBZxrRdwWhN8nIkuJtNUCjxeoX3PB6i1orJejy6ig4n5Y7JjINbj4w2AmxqONTUYv6Vo
         pFeDMJae9GI1YD7dcvuNaGYHTXjjAZVq6PzAr1RkKnkRGV2kPdne8bUc1s+Wjhwc2v/q
         GMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513395; x=1798118195;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiXCgDKS7IByMqb8dDlB04icWN+NfhGCdyg+K30Ig18=;
        b=L8vY0p+7rrQWlCN4YW3RZjv6dA3lmJVgkbFq/wT7VVqLd8XRssAG/i1jGl1pljfUwu
         ilzBywtvgFA/0yLbb4G69J/l74mwjkXnZlEnhQ6IRqGSoWZnMgM6HaG5eDheWp6J4KLG
         ZF3dtNOBOqlF4U4/TXEN8fQC+HcDxzbe6vWVDFT8gfYBw1+RRT4FSR7Aisucxq8jm28s
         Y7wx4UNggxEr1dLAWPeR8wliOnrZRyRaCCwMY0drGwESrDyxV2Pnmxwf8OQCkU7pjCDg
         4FtBlcRBKBnokXywbZ8tkQ40GLBxdOH7d9C86NsiHZuBRpAxxSAKFj4ZLIJgQSPM8YuM
         u0/Q==
X-Forwarded-Encrypted: i=1; AL+hErF6P+acEj17hGTosvRkdvoZsKjP0nUItnbp7ifFta62YiyzbnaZjOJeyploCIyVTcXSfZabIAE30w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/8L749uBzkdcDqPXLpxBBpjd/HgQqy6n6Njhtfza5aEuHPMrY
	J/lVD4w1RycPbW7kFdkjPryYJfPbLDa4z/GrvGdUcw2rmrRKS0/qO5YSGuVtOri2lf5GUqIRLG1
	pYGQ6rPU=
X-Gm-Gg: AZFdTZfBKmS7raI2T9PEW/WzSh1gCoFgVdcteBJHFIu+PfWG6f5928aaDsa4hLq7Prm
	o/6PVT/OkdoLHjKl0KrPjDvLFaZCG2MnbQdcURfVU8sVXusBaPvdvBFMa6t89on6f9ZRHAiWPmg
	X8nq3kOq57+W54CDWs5+zDOph2/+K6zVSKyXL9FXJoPmUfNkld+nDessJoPluO4eUwnOQQ6Q0C/
	hKnIOhADlWzMbQXqzRjxTqqay8j9XpdiRNjH1Lqd0sSIvav7bMztfJkokY2rrFv26cr45YgtSuG
	pL0rq6dGf7/I/+TTpjI10BHpg5yLvvFTybaNdJ5141SvXQGqMFFoEXQ2InYJ6gw/R0zeDQOPWWA
	T/pD3q7ZS2VS1z1V0XUdvr0FcTiO4dmCWm4Lhom/znGRpAxAMAmduaA/JGU9STg7OMnRj+CkcD7
	7clTxopwX7zGgAkxuJ7oeOvPiSOtDz2vfMzkvxsQe6L0PheXCT0H3U8MG2pwwNVMDbgxwWZlN97
	YzukPGRlrqob9Hmuj2CstKnuXCdK++YgBCm5coTb0ZomVgp5lEbs1qpJ1ACriBG2y9jxRzaHOPy
	5D/msQHatgV6+KYrLzeCkjiWiz7DAWN6Irbi+32IRgRTTOsRZb4iiYagRKAZ1J6HdoOyfD6lgjU
	mZuzOf2sl9OuDC2870HNPCl4EDKg5lqlYRdlXnI1uI/mdfqtYVtBwe+K3t3xtHpa38p1kPlY=
X-Received: by 2002:a05:7300:bc1a:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38a7c33aedbmr252916eec.6.1797513395195;
        Thu, 17 Dec 2026 05:16:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm7843511eec.23.2026.12.17.05.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Forest Huang <foresthhys@163.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org
In-Reply-To: <20261217080740.1878908-1-foresthhys@163.com>
References: <20261217080740.1878908-1-foresthhys@163.com>
Subject: Re: [PATCH v2] io_uring/net: recheck buffer exhaustion before
 continuing bundled sends
Message-Id: <179751339436.82067.17347783106157748218.b4-ty@b4>
Date: Thu, 17 Dec 2026 06:16:34 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 16:07:40 +0800, Forest Huang wrote:
> io_uring/net: recheck buffer exhaustion before continuing bundled sends
> 
> A bundle send that stops at sr->len in the middle of an incremental
> buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
> the commit leaves that buffer at the head of the ring with bytes left.
> io_send_finish() trusts the hint and ends the bundle after the first
> chunk, without IORING_CQE_F_MORE.
> 
> [...]

Note I edited your commit message, you should never add "[axboe: ...]"
notes, that's for me to add only, it's a note _from_ me. You also had
the subject line in there twice, and an LLM reference that isn't needed.

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/net: recheck buffer exhaustion before continuing bundled sends
      commit: 18c899dca50593b8c5f288c0d424cefa3fc4794e

Best regards,
-- 
Jens Axboe




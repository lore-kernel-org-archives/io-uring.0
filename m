Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277943;
	b=M4wyuRuFgZ3i6m6zOfIlpRFALBVfEXpZRUeZxPvzmfyJLQnVjWeQpsB0Qh8pBb+WinpX
	 oXWrQU3vMD/eyE0QEXbqhpPO/84UAwNW+myFMCnBllJiq+4fhaxz1twuWyVQZNKBCfKef
	 D7zyZ0vGMNgPOwLKumQLQ5dtPhtP+dPcE8nNLaB2opwOOlRlIAQ4fkqTRXh9nnwGHq94r
	 d5wGVTi04inSjVWbaNmdmKH1iSHN+E/dM2IaMXpRVB5zeOYcKRjwcejPy8Lk3z49HNk6X
	 rWB9GKPwJDMbsym43VX4Brimv2pucB7ANHByO/JI55cohUMFs8dm9AxSbz+gBqE0uHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
	b=UAmSrbv1XGesWitT4FHt2ejQ9c8sqdIjmUeLQq/M175OvBF8IqbTl4TNBUSrOHVQqhj0
	 rLptzTNsHryLWcKtG+EWDjA4KxXs3R4pMNkS/voWCMN2Ec/eDCSyssya6zpMtEfdRpXFo
	 YzW1UqUHWtrpF5BMSEIWeAqZgncn5m8c7yxJ/rxBYhPVx9ms7EHd3RdDzrm60aLIQiLI1
	 496nLx5t3zAYo77DpnGyNJwtmR/ChYmUotCagiMq8q8P0kIlQgiUvPoFXLcwQrnm6pca2
	 GI614tq238DKhqD39OH9iK1wtQA+lIZDTW/y/MUpHeXHpmpSq69Lm5SJ7a9oaivcrSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98034606A31D
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98034606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso1648098b3a.2
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277942; x=1797882742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=DrcPQA0a4dExU59z0wcJysoc3hQxQkklk7z1HnsSgPU+mLGJHei5YEiNJs+mcStQVF
         P48gWKZYDam/QZfoLV84NBW3hW3V9L+Jy66nARThet4mYF4c7KFg+IRqHsIHtGfqte6g
         a6sKe4RD2Q8w0F9wVBAbkY8AKhsGMdrCOXAJUY5tRoEsJxLZKflovxjXVAFFeU3wHWiX
         VkfGum0GwD9I9B5xgUpJy5HyhVvq0ND06HzLDNbNsnfIMVG+8I/+p4/DJhFaodb+/9C8
         iNkNpqnVaTn+5qMOa1EB4dJfWNV1c8z7jaqCd4iPGkGGyYACneNhelTrKrF/fnXz1AKO
         Uj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277942; x=1797882742;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=Kst1N8a+cEYx1BEmEr2yZhSE+LvjRRssptPgYFxSEuUmBEMNyHPIS0EUBjxQYThe95
         jO3FJ6NT9T10SMnNHJGMlWRc087BBN85M1amnEWc5VIxMH0WppsreFSANf+ezu7/THA6
         69dxMlbkLaXDge+7VuTuIlWFhlZs+FshuMfa7WqyQ0L9prN3WytmIovg0SeHcE6ATAns
         98NpFlH+FaJWHHqKZJV4om5/anTfbIeSk7w6x7IMi1zoQk0Y7cHwHihejhGrKSNJL/5J
         j2WzkfzsqxYnQebhQ3xw7mUdvazl+eG12Z/tFQaDGzgqlXT1/Scw5kD7OAMLS15+S/l4
         AmSQ==
X-Forwarded-Encrypted: i=1; AL+hErGXxeUWdlcwyb0LMnhbXYh/xa0RkIJ8DPBdGW8REZIl9uBbdzgkvcBQHQL0r+ljgPIc5oRt2SEclA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyFiFNvEsYHhYK+XbVoKaa1uzjFtjCCbCJkHhxTOIbu54tyB0f
	960cb9xra/SuW9OwKj0amZlrdTCoAJfPvuNXWDGvr3+7ZHcfaEcs25/D0zD0VSko2gk=
X-Gm-Gg: AZFdTZcwb21Wt5aJ/atGmMzSoic+o4LrDK4sK+nHUs0U6rEDeetyoxkY4JNMIF61veh
	2+RhQWlmXPrRD2104J0RJExUoMJ6HhQ8imwK0lfJPp7ykeLqvWNwiY5u2BG2EOE5AmZURpM/igl
	IM93KMjYxyIi6r4iJCpYAKe84TI6CvZMdOAw4FrMJIuFIOHj8xI7DQ2NsuiMbrq4cuY6W1tjT7O
	F6pBUAGakyfJIFTF07bEER+RmTNS7Tze8p0TzQHlmMOvEq4AOQm6yXNXfq4zLxIl3YzmA+WQfjU
	kiqBOhaiZYu6eeojaej5vblqRGx/WYyv8jeOvvVI/SI+tR/5X6Gnqbkl4yKMSxqIOPzUzKicsr+
	hC99SQP9hAQO4lIgYec04SrfOYTZxeM6unhzc+ejD+0sPRC8NTj7mIVtXPaQtdMJ14SaLECcMDS
	hB2x6AWD2DlP/a92pES2WdisIEzBPB2v9fNNN+uePEfTCzyssoimqrmZQcx8UGg/9R/2hL/V4tj
	NoImjwKNkc2WZTMgV3ieGQ1oaQilBYGI1UiadaVhfjAkEJK5r8bsQsgu1nsYAWps2m85ooAuMfr
	nSZlWDx/YEgPzkRd0XAvmcfgnmKDd+Ixi0LLPXBJSZO0Skink/lHYAaDcq+sq/8kJzzFD7KKsaO
	s5WvxgwFe+odCFuelbnRXtMH2PnwIwqRaujjmKJ9LAOTww1VK
X-Received: by 2002:a17:90b:17c2:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b8ea026046mr5444027a91.36.1797277941961;
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47d937sm1467627a91.0.2026.12.14.11.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Message-ID: <a02209af-3e76-4cd3-b1d4-d4ca177c29dc@kernel.dk>
Date: Mon, 14 Dec 2026 12:52:20 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the
 maximum file offset
To: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>
Cc: Paul Eggert <eggert@cs.ucla.edu>, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/21/26 6:37 PM, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.

This doesn't appear to be generated against a current tree, please do
that.

> @@ -918,6 +918,7 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
[...]
> +	count = rw_clamp_count(READ, req->file, ppos, req->cqe.res);
> +	if (unlikely(count != req->cqe.res)) {
> +		iov_iter_truncate(&io->iter, count);
> +		iov_iter_save_state(&io->iter, &io->iter_state);
> +		req->cqe.res = count;
> +	}

Looks ok to me, write-side too.

> +static inline size_t rw_clamp_count(int read_write, struct file *file,
> +				    const loff_t *ppos, size_t count)
> +{
> +	u64 pos, max = LLONG_MAX;
> +
> +	if (!ppos || unlikely((ssize_t)count < 0))
> +		return count;
> +
> +	pos = *ppos;
> +	if (unlikely(file->f_op->fop_flags & FOP_UNSIGNED_OFFSET))
> +		max = U64_MAX;

Let's please think about inline and out-of-line and the common/fast
case. Check that first, eg pos >=0 and count <= LLONG_MAX - pos, and
avoid the ->f_op load and FOP_UNSIGNED_OFFSET until it's not the
common/fast case.

-- 
Jens Axboe

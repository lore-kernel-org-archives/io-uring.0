Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909007;
	b=pCxYsHLDtX3aTqi2ljKXFRQeLL7DfnmlkwEg2ylegU18HIobesEan4Wwi7Nvw04S+qXq
	 uXYy0qWuyCzGqKO/YKHgbPI8YQjMM1HFu/DiPi6CAWLHFkGDP5pzW3wQECVtdcvIalTZg
	 AZMQZda0mlshJkrTdvAFSEa47+4dkMksXw98MOr5JOHR3BdqAvT30siido7CveCrGxt4e
	 gHM6HQBjHEEesY8XC8ggO3ZT14Ajjz1ZEpM3psyjao60cmJ5gMbPmgTS2dtNc3YQv1/5B
	 cbzqywI4xxUGfQV9TLzDInq5dZ+d/BxE5lxbBr8/SK8eafz72btFuDyNXNobtVL+aGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=DWjADc/YpOkSlTwP5+W79qry1pMFicPRrL1FJo1qtIU=;
	b=un0T+ORkq5BBzfFGwiAuxK59V1pfD8oIdI/WbBtSTE0IqmIl5T3CX3Av8+Dv4LlLvOuS
	 6iUTMOxaBYnYn/yVVObug3MQdUsQJ7kQa7MDJcSKGTEDEFltL4+mOywplp0zybH0cObFt
	 dIVAx5ZswBkLVyNZj2/W039oxmrvDlRpawjG5DtJAYooSwwsdLivaIPVuizw6l0nVfyHH
	 AN6mO5JKE2cRytndftxNw2wM3wVA+gohhmh/e7+NkzbupAra2GzXW5l9CkT9zoyAegbJo
	 GjJy6zSzOw/Nmt942hlWxqWpoBO5fjFSVnzWaou9FEPoQWZqOHWVnoD5nxz+aDEBYig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bB3oVoFV;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5798D606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5798D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=bB3oVoFV
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso16081705eec.0
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798909006; x=1799513806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWjADc/YpOkSlTwP5+W79qry1pMFicPRrL1FJo1qtIU=;
        b=bB3oVoFVoCitB88sf0MWT/Hv2A7kUhFF70OVF7sFHvAAQtNKjhj2P4rp0qy/90kSdp
         YPUvUzNzGlZ/HrWSps4mcajnk2dTJVHL/t06HHJzuswZFTAw0TxwNYevJfBZHNkQXwnM
         E/JndvHCjoPmfzxTQv0tVGfect0rJu6hEtyPIyP5ZmJDiSMQL2Ttkatt1YjMxH2/FRYk
         E+LZmxOYFrfUhcOZnbdnPI3eRzzI5wGTWSNPPb/G8u0y/JAaNMr1v1v3bXJNW8jKLuVj
         Y46hXAligIOIR4Q7vCxhABT112SJd0hKBfRrDGyYNkSpL3XdgjCyA5eomX17E+c5cOdI
         Uf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798909006; x=1799513806;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWjADc/YpOkSlTwP5+W79qry1pMFicPRrL1FJo1qtIU=;
        b=S65H0gYzYUp2AChO9cf1lKA4T8y3h55SBk9q3bsVidzlGOwUVsGC0humGEah8agqk9
         WiNdOvExilbzcKyxGAZjdCaCKpKDsbWLoQKF8G0pYz88oRZMGA6JFyUbkpiVZP5Sri3w
         J41Di/BUm5dmj1FgzuPCkcex0V+shwkmZkjibca0Qh/lFztKGYmdK0WVisnpdizA7Gsh
         S2gE7LIIujEVsMq1K/yr/8A2PbLf9CeQq0Ciue3UVTvVuBcGDfeuZ5PqFFAwB/0nAeGz
         UI0HMDV6OQNYihPa4uJRQgCqCOAjC5TpzMavBmWURSK0vQu1IUT8B8ABf9Ogc8kKNDHK
         0uOA==
X-Gm-Message-State: AB4q+uHwAvdKyB7WVhkQOLb8lM/ydGw8aU1+KUGWsMecRbxSgIBtp1mo
	Ma/8UTQVr7IZWGOk+cDFQ9Drr068q79cM9JW4egCRU0O3ml847vLbF1S9kFaTFV2+tc=
X-Gm-Gg: AZFdTZeoHXSt9KwJPn+DLzsMn9OmzqKZku6pO9kYFOS6R6/Zowamcioh1jUWaG+6O+W
	nUG6pPJIutK5ysrKvaP17R6+Osbvb43Fw8iirlstmNu5BojVpuDBlAbADU/0e+8MNDg7YULPVkR
	h9EtyKCXNdKTNAOga5nDj+WaL8yGS+aCB6qHt+ZubF8EGfmq2btdf16VsJOVXyGd+n2c+GLbiA6
	pCoCok+SZe+dqwUdM76RP3uM6z9klzK6JoIeIxhZXzHaKCcE7rgZAX8etfMj486rdtXPkP5TbV9
	soCpM6QoHhAncCtooRQ3LdKDbyJhr25MBnR5UJgM4wdzurtzbKE1Y75BAdYkoi7HsA+HSyUfVAV
	ZVbF+BakaGaxpMpssqOjLVjd4DqHSmZXbY7HsmBN1QPiLLwKLEzGZoT6OwSSy2o+BfsB1FPJUwo
	/LKam9MA/45JeGYcGUrAXJzIAru1q6fTa6Xkeg/+PZ8XvUmnGFm5dXabujmsqKDOZA9pKnK0JZV
	Mo0GlaB8RFSsHLWP45HExEzaJh5PKVpvGkJocO3qt2TUZOdecJhwTTxexJYd7UgrEkIiOC1ot5Z
	FwUqs9vuZ7Vc+HZAwjJbjuAUCecCGRmHcAoJFLz8pGkDD1hHGh3C2Gj54EJThBEPGA6ts0jylCi
	So5dR+wt1uCqyPWwzQ7aj3OqqqZXhPQHl2Pzu4nvY2As9zJ/Gd/+a32YVCVkOKMbAY79jw+PW
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr51498599eec.12.1798909006312;
        Sat, 02 Jan 2027 08:56:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm81816245eec.9.2027.01.02.08.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:56:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Fedor Truntsev <ftruncev@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20270102-io-uring-hash-bucket-unalign-v1-1-9b25f9a53f54@gmail.com>
References: <20270102-io-uring-hash-bucket-unalign-v1-1-9b25f9a53f54@gmail.com>
Subject: Re: [PATCH] io_uring: remove stale cacheline alignment from struct
 io_hash_bucket
Message-Id: <179890900564.647286.13937985510247142175.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:56:45 -0700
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

On Sat, 02 Jan 2027 05:57:37 -0600, Fedor Truntsev wrote:
> struct io_hash_bucket contains only a single struct hlist_head pointer
> (8 bytes on 64-bit) and is used exclusively for ctx->cancel_table,
> whose accesses are serialized under ctx->uring_lock rather than
> per-bucket locks.
> 
> The leftover ____cacheline_aligned_in_smp annotation pads each 8-byte
> bucket to a full cacheline (64 bytes on x86_64, 128 bytes on 128-byte
> cacheline architectures), inflating a 256-bucket cancel_table from
> 2 KiB to 16 KiB (or 32 KiB) and multiplying cacheline touches by 8x-16x
> during full-table scans (io_poll_file_find(), io_poll_cancel_all(),
> io_poll_remove_all(), and fdinfo).
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: remove stale cacheline alignment from struct io_hash_bucket
      commit: 70df97637f5aff07815325398897a9da5e7fcb69

Best regards,
-- 
Jens Axboe




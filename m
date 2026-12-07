Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614523;
	b=lNCeHGkrKmofuwabYikIUEZN/8uAUfc96QS+IFZboAE2kCcp3oN2UPfcopjnDmSDCd8D
	 98HqpQzjdzSiKCFO734f3tb1bzXFAz2Ixe80+9qjCkP9TgY87qLnftffY5shFOsvTmX79
	 qxioPBe3mKVEDisT/cRUMMjWLuRBVLzRRtuImt1ecaZqbP/4EBv285GGX0NZ+I8gbio0/
	 lAAqWHUL4QkBqCgakJO59NZiFFpJ2i6NskKVs1AHHDBXZscI7L/MhicLiH/4oMu9J2EYN
	 op2MFxctdQICYWFH7Hv0oopIxJ4cDZAi+nuSvZlstcZN52rQNx7kxkWb4dQceBjlZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
	b=DEYgonyfyH9hLk6ceBZydp02VmrI9dbdPgqM2D0cdTlbeQlFn4RoQMceNsFf85okLwRy
	 Ap1e2MfmHQOWz3A/kKIATUOtPSEQtKrQ4o6R1o2hJvH+ancL0HGhBDdCkoVWa/AQxsAUd
	 sD8d87G8RssFPimEWi2KX9UPuofdhCu+Lbu234gR+iryt0xyZ7fdrHKrV0X8dgJ3JFITS
	 6rhbnRxckA0ZmpL9P9pxNlPsXM2x2sVdq5LlvCAfAPeLyTd1w85yGtC9JDlgX64AREsHt
	 eiNA1OqNlHiROWN7fqGBofw+kTumkvzWFh7Cjhfx1Z/4mkqVpSI8fgJVyQYYvdKcetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iBgCfrMw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CE1606A31F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iBgCfrMw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so4112479eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614522; x=1797219322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
        b=iBgCfrMwmCRrbCZdFB0c4s7jLmxSX0EzANpeZSzhdYyo/sH4JRfnN+J7Gd1DwAyqF5
         JOfRFTP675QEvKufrPiHlR66THmjPvYU4eNEh3kj9Ls2FM2nhtIxzbeM4GlAFFUpqp1v
         vF+G93Uy1+fPXvZDdbrtbBwlmRUSZ8UUGcXbe6p6Jytvkf8377M1+o87wyt4hzTghB4x
         4ioL27d9TEqQolux09ZUSKCHYVZ4CndBAvbS5Xl9cyiW8zkHNNcnGXaA2v65d1a4y3ED
         bzKWhDdL8gg9JRJAoRbecMJ0bhFkqyHZtheWXhKzn1k7hsnQt5I7avVcObI3JqUFWzXV
         W0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614522; x=1797219322;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaEjGzCSCI5/KsoDJBI5YdPV+4YCgbjpM+f5XI+UssY=;
        b=oB/OqkpGwPkYpgw/pyA9C+9wYXn5JkA7IaQo2C98VXjudG1E45W92urriYkMcztSoY
         eJi6a2HxOweNV2tgNBWcc6crPScX/Dk9tGNC2bevFAPCoKXju+tfatYQyLR23HyNxmFy
         cNdCyBD9BRiC6h0CqWtlnHeXea/fBV+7uk17rzcF+h9rUy4q5BPb8QAx6ogtQge5UA4t
         X5a0ZwOrW6IdIa+UOQQCG25PqS+88i/EqGvKSkEGdwZYmJwMONiDOKP5Fmcw7KBh77iG
         iRot/v+Hcb/HNEBVDBaJFKJpOPDA1vLPJ9PzSTluk8oJp4JhlqZgCW7yTGXqwTOyBtd7
         lDQQ==
X-Forwarded-Encrypted: i=1; AL+hErHaF1MBaPiogWZZUIoAVHBjt3satMiIT7D0p/F+5TpEfYHplRGoEJEZaDdL1LkclcXe3sowjzun9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMwjPUeYWpbQkLpO9jYdSPITGycrU0+xuu33NjnqVa7e3bXR7+
	88jZbs+vC8AZApcxkdFkyaqIku3gT71PWQesxVU/tBXncoFzusdAhK3e8drWqeu58FA=
X-Gm-Gg: AZFdTZdjwyIID0+EATrGfcavhcYhySQenpOFV5z44qCBiCAFGmcCI2YBFibRVldPhw1
	a5WEYa7rSpcPewRmKkdVHURQtRiUax1ay2ggI+KQ2R1t//eSTdj+S+j7eC3ndqSBVq90hsCoeBM
	soHaaApcOxHF0WcEvg1+FycZHVpRsP/Ngn+97v6NLhRWz+K501noVl+iq6qxTHM/jrNmWinzUwd
	xlw2/5za9E2CZ+26SlnzB/Y78tBhJFhqeAxYERB0XWYfWyo5kv6fm1aQSjIp/EWn0/39rDEN2k6
	TUGJ8MXBYRty6321N0GC0BQdzFMdeHzELP31k3hifQUHLMSIQSHRiTQFWQr3Wk9OAGUTKX7kXz6
	nTVeiMnwSpL9i8a5pf7BQ7RMiNAjN36p/C5BXG29+V45zf9wz+RfVQcz+WgV4Xp+LM4W5g3EbLB
	KDdrFCxYkYGoNOsaJIYY8LMzIvBS9IYp5jtRvzr3lyzcdi+ANJNF/sPvsp7k0o9W7uUNQ1Y6zCW
	J5gWipazdFzDplU+gw3qZ7pjJI36RLpuOK4Yo0KQi6sAk2lNvXLG5q9vHR8qcTk+fAjAoPW1ePK
	iRRxgYYgt6U2hM5zdwrQo3Qz7LOrCWab0EIf5qGiXuTcM1k1DfrqY4EMVhuSI7fHHCRZ0KR4brz
	Ara4lpuAmsdoKOtCHD4yIeqUAJK9Uw0j1YJjW0Dvkoi1AphmN
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr10565058eec.41.1796614521831;
        Sun, 06 Dec 2026 19:35:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Tao Cui <cui.tao@linux.dev>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
References: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH 0/2] io_uring: charge request async data and iovec
 arrays to memcg
Message-Id: <179661452112.271878.3483036994015121423.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:21 -0700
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


On Sun, 06 Dec 2026 10:04:47 +0000, Hang Zhengyang wrote:
> Requests that wait, such as readv requests on an empty pipe, hold
> allocations that aren't charged to memcg, so a cgroup can hold several
> times its memory.max in unreclaimable slab. Patch 1 charges the async
> data, and patch 2 the iovec arrays that vectored requests import.
> 
> The poll entries and the data of a single futex wait stay uncharged.
> They are allocated with GFP_ATOMIC and GFP_NOWAIT. With __GFP_ACCOUNT,
> the first is charged past memory.max, and the second fails there without
> reclaiming, even if the cgroup holds reclaimable page cache.
> 
> [...]

Applied, thanks!

[1/2] io_uring: charge request async data to memcg
      commit: 549733b9cb93577617d0683d778eb42d7a1411f0
[2/2] io_uring: charge imported iovec arrays to memcg
      commit: 4bd421288e3704d5000695eb9baf15b875d0f23d

Best regards,
-- 
Jens Axboe




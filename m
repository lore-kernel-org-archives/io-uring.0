Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614652;
	b=r4Igb4szXT1YxlLcOvAVYGn9lHnlLfPILenYUPYI2774/TsT2f5jF6euO3xQs1Ft9HLp
	 E619BnRt3VVR3WkoEHJxp87yyZYzj6FvLs+8axk/T5zga3A6GW+ZoCVZKfYsifvT7TkaK
	 kjNj9MOknrA2TIoRvzr7vkJ5NnZmerlz9t18fulGsjKfpEqcKmcmmhqAcrTBnquAM+ERS
	 X2BBI7zcT6b5nw39vbTAjRe/3ZQKzdpYnsYO0/x//27RUkT6R5TDo634Oirq7j5H6BPSB
	 wyuPs5E2W6k4VZzBNB6FGEjUQ4jD0snpdpoFWm7DKm5n1JMTlCrKuIFFeNavb3rOS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
	b=A88XmJjinUiO05T6IGESHDbjHkNgho4d/Ve5lqlYEz3BF8VQ4tly4jISU6I2ZBe8nLpI
	 EranGsSsHqSC29ERZHRwrlqOlMwxt9M4kgVvMV4Z8PGXXfj2pLpV3vhPIQhIE/OIp15GF
	 mclG6RZmGTn91SfKg8KJ1YciLme+dnnprn2eL8X2XqXqkgx9Yee+5g+CCdoosxND6BO4J
	 nc81oWwq0MrKJ1wBQefhWUMtI7THePwmiNeYOFfq7Q1VOiKO6y3bJlt0q/6zTZqFjmoyJ
	 S4N2rX9PVcbRg7PRO8RjOnx96NWns0dJ7K8Q/fq/3ePX4usj2tY9VVika34trJg/LEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9E8606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso3703273eec.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614651; x=1797219451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=JhcEuHLmZM4NMTCNq9LEccxzuv/LZR6YzwNHjFLB8GqsIW0L4Qma0GA5SnxqWJLcBY
         IsRDZn5fIjzMvmzPwlQBO41e9jdJwTebeSomfaoYL2607qA9yXwVbhDQbP07pvUFOz/V
         959t3GVnuU71WdWvLm4nQSbaa6it0M1Qm1J0mNApTq2rOIwn79gIcveOi3aeIJFkJA7H
         o2CH6N8urdBBfLRivyGa0oQQsSU1h2qPxQgVlUzyfjG5N4rfzfy16hKcISx0IsWLP2j+
         +fWRqzGi3fUoupUvS+00JvTsWoCtWdabTbUne+HHbwLY/HMm6RYtjQcAmFRKJUyGznfB
         /DKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614651; x=1797219451;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=aoB0DzWsbxEkmX0xq/pmEff0WOhmSKUi6GlCUyBeSJMUuBPAJ6IwHgLzdv4tiieATD
         wejReB4ScT1SAkKmtvVnvODXg+mJHuU4SmG3FHgJXuiPkeOSJib4PkNVlbE1o3blxARm
         tbcYEd4kuCt72MXjcn9xyQ6RPjf/i0G5KJ5j11zPZCm1Yu/FtJyqRz6eLJLpPmi1PRK2
         oP+4iLCJrbhEhujBEl7by0nJt/3lFToD3KzOOQSvelQpjJBctfKbF2tyvcDFm+7rOj5t
         IQ8dzVUO28fWnQNUl/1ueEgixjyEDmCHHab1MpfjXUClT5kH1wKGxXI3gsYutLgl8idp
         nm3g==
X-Forwarded-Encrypted: i=1; AL+hErFCxTH3Li93QVcoQ4ZXJLkWhRI6sbeU+09Top/xBSB88eTUbph3VHPJPfs0+PLL/Egx5PyRqwW33Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbD36ySp1MpFJpz1Bs7Ph6fwkq/rdu+7yTlEgtgWBlFphSQiIp
	cBqtAIhXcdMzvnNtbkReoWLjcZasjOZWmgxLo0b3jvFqq+0nAdwLvKNRc3v+kH7ZcUOVzObhOBt
	VR1fQpw8=
X-Gm-Gg: AZFdTZdSP5B/u++hYIVZRrsBa+q6+b39wVRj6c0KKtejtHWf2zQdnOTVh477TgUf434
	mdFQNhvvsrA+E7NlQfDEGNBe/uuK/2M6xG/LOyx4DvH/tdD/VOcbRkGL7Us8w1AV4zNuFcx5D75
	nfv33mTjOHLCIlP7HhBIcF0ylDQF50f2WdvF8/ZPdQaAHr7vVw81c33JGf8KsZMciv+6sxZnTuc
	1LtHB/YIA+U1Y0luJBc3I696Ck5xCYJfAx+lkQUOimvEw/b0BqUx4JhXL57o52AZnkYe3+cyRFR
	cM/G3srDKdfQ1dnds6gNmeuJi3D2WJmcLnvvpfIcOXpVtpjr/oA+bSPFD3g7KVr/amx28y1mvnX
	AkiDVvSKTziWUF7cz+MAVcwk+rJRgrEjWI92tCN+WIYPpukThXje+r04pnd3uIzuuXzLVs1OboF
	uopElLOUeaG3gZyaKqsohoSNmUU4nzmjKQwwsQPRXU2Ze8ybpLq3ZtuRnATrCd0pkgCs1EuhJvO
	rFV7SsSDVtCmxXgyOTU9HXj4gpLbNDRA9Vk2VKyL21ycehdOIYmCxUdFFj05hyF7/8aqKZwWkc1
	vogZIbT30qaeVT3knvxwuqnE4T5dogkcrIwb6mLZpAYh0/BLYCU5ehiSWyjWPDerypbIiuBzg19
	kKwvwgMakiv5QYCVSVmZfyakMo2BtLnH44cLKGkJgKeSGEzm2
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr9516715eec.26.1796614651513;
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm35246777eec.9.2026.12.06.19.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Norman Maurer <norman_maurer@apple.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
References: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv at the
 remaining limit
Message-Id: <179661465087.273376.9652218976777955574.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:30 -0700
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


On Sun, 06 Dec 2026 04:21:27 +0000, Hang Zhengyang wrote:
> For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
> total number of bytes the request receives. The bundle path caps each
> receive at what is left of the limit. The non-bundle path receives up
> to sqe->len bytes into the selected buffer, or up to the buffer size if
> sqe->len is 0 or larger, so the last receive can go over the limit by
> almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
> provided buffers and 8192 bytes queued, the request posts one 4096-byte
> CQE.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv at the remaining limit
      commit: b5d802b5bcca3350851e18b3c1a1442affee24e3

Best regards,
-- 
Jens Axboe




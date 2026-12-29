Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551282;
	b=TmJJ6aDaI6U7DyF+m8knldoPwpW+de3VUit4MIvhM1NrjKkeGL1Y61rLbU3V2rW/V87k
	 tg2ePHMhbfixvB8O3yEA7XFFG8gKJ/XG32uVjrYTKzw2wN6joPkuIbxQtkOaqO2Z2Dlg4
	 g+94aFQFGmy4DvK1gAqBO99BDlj+2C53Bw4TgZVfizXdW8HOM2wHdoY+4N5dGA8YvH04e
	 uQwjE8slr5t5TRccU+MGA7O5YsG0YO37oxhJWpiZOZpIAuPyRRpHumQYfMJXrbhBv1x+X
	 jD8HRSrnkRGjfG1qWpAF3YE1hUT6P0dFtH5Kx1TV6UMVr47wZSZ4i57266INCmdLL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=zA/8aRF2zrfUBRc2qlyLY4kBMO7UBK+oQk6N9E6M1H8=;
	b=SDm1ufzCzu/8hpUxLYF4BP4T4OrvWbjsUvObRnYKen+spQQG+/WkjMSwfWQpxQb6jga7
	 bxBx/ONSi/sOWqRfaTc0n5GeCsWGfmIa+aO4GGZ/BxpKWIVJqh0JZRSd2FE4yF/QfaiZF
	 dsRZKKF96GN0QSRpey+3WTPkWfutN8odAxxfYOynf1Crne87TV0Djfjf5cAE2m/ev7rKg
	 jIjCPCbhTuZhw3A3F81uKebbNo9SrJdGFrNOLPAgefqy0LehCdIHcB02ekRIcuUXP7ZDh
	 TbK/3C9nrhtp0uVlcXAYZUpAbPrhDl1UE2RSaUVvvkB9g6L02wslCUEgPHMW0+8240A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IzV3oLaC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07874606A684
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07874606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IzV3oLaC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11720227eec.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 05:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551281; x=1799156081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA/8aRF2zrfUBRc2qlyLY4kBMO7UBK+oQk6N9E6M1H8=;
        b=IzV3oLaCB+WLMQm8KYViL217s1cTy+vwvFa+QFQlnmieZ2ch/7TC3V9p1C8SOgNYNH
         bQFOgJHE0UXF+1jaxr1o7C8UO8hJvbdPiBuGQCDB7SQhIFtHQw2G5TEZ7sHqNMBN3c+V
         d7wscoDT8oNadb7fG2SQ97u9meYmt9nucCVoZPE1rbAAXBLtTXhGfziJH8YL2O1S7k0J
         7UTX+gT0BGYrgt9lczbgBvtbPJB92OMMRlH58N/Qxo3sR1CRaSvAmZ//Ob4KL259T3Km
         Pnmk/LaRiKDBdmL5fbT1eoFr/lsIoBDo7jex86KQ0umhyvoK92Qz1SzDr8MvVzT64+pW
         H4fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551281; x=1799156081;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zA/8aRF2zrfUBRc2qlyLY4kBMO7UBK+oQk6N9E6M1H8=;
        b=CAx1VDSUo8lGcBOa81wvBRNgpUP2QxZpVXF0RBi9GvQhC2PhU28JCsFhgBKP465ki8
         35zVYuykEPk+gAGWEZ2Ql0k01wtKVn7As0J4Esc33npps0bQMtItGYly8OXIjzcUfaGS
         fY9+AlpF7tktKjKkULm1eJ5a2he7g7ST610h51YdD+S2KvZOWuK6JO5kgg5NVs3GGtOt
         PHHJA46bZBiaAvgmYhwE+U3aYWalNmp7fwqsydrKVtlp5m8Qpw7QAioP2Z2gt+YIfsDj
         gdOdIFAy9E5pPFFgvLA1lFHaO5nlyD0JaBBqVLo2abE1u0KoxFvMegEPV2LLrCK/47c9
         0G+w==
X-Gm-Message-State: AB4q+uELk2QDyShNKkSYZGHEDYV6gDx81Qft7vmDkhAdpuZ5Wa3C5NXS
	e3Xw3CDIluLYKRwApCqWe+dni+Ms7gMSJwgJJgASNu5Qgiu6ldVU7NRjJL+KNPHm40E=
X-Gm-Gg: AZFdTZdYnlmxlzs7tvfafAeM7CQyrqmhTCmurbccIIv5SyMX60HeenB31CG6Vamau8P
	MbDJTgMLFVCFeSE6e4q2JUbTvwDlvxO6AzZKevwnn/spxdyRVN5l1r/Lg0tCNtUVCLCckSm7Myb
	+3e0oveSN7wkeexznNfS6W+EqZSsWtGOQbR3kx4FCe9pMfisAPDHmG0BZQ3T1eqixFAR8miNlTv
	XCMzZmJzE68wtp743P7c3OTghlKkHjtYk3ECnWQk/6OubUod2isqFqSuGrOk/gjWulEEj3bo2QN
	4NH+IB1wzesITWBBarAQXUfjC+fYSd0cMJ76SL0Ihno217jrfsOURliDgN4b1iWnErEvrXL9/4E
	PMXdpgiotV5r2b8TP5ol48YuZHVEt1l3cLEcpAJFWgX5lsZI5XygaqQRW6jcxJqarddDYl3wUnI
	8PPI53Ilu5ePmfYvs1xn0xaBc9tk0rxhBOdTTXPMcKOUbiCYR2auEZcbi791Rzet5kJmdXsPpL5
	BtXAdoBqswhKMN0MFy4pT8sanrDMtb3+Ep8Ce8hq1oHYHtu6ViGLRUj1OKGPeoIS3zhZb8MAVUZ
	iO4cmoKLMh8mMqnMLJOXAiIBcyYo0W3P1QExbyvMBRf2yMd0Y5VuWlhQIwUglA7qWveLtAlGrEb
	TenMeAiIagBCVr3CNbZViJ/kkR8Ma1l8PbEYD51R1etFXDWgCgOu0eRzGhWQDwN2876ycVC25Tw
	==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr16162238eec.20.1798551281100;
        Tue, 29 Dec 2026 05:34:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm70113863eec.1.2026.12.29.05.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:34:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Shawn Shao <shawnq1@163.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261229113122.3637381-2-shawnq1@163.com>
References: <20261229113122.3637381-2-shawnq1@163.com>
Subject: Re: [PATCH] io_uring/waitid: account multishot growth allocations
Message-Id: <179855128056.247983.35059614649290471.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:34:40 -0700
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

On Tue, 29 Dec 2026 11:31:21 +0000, Shawn Shao wrote:
> The initial PID arrays for WAITID multishot requests are allocated with
> GFP_KERNEL_ACCOUNT, but io_waitid_mshot_grow() uses GFP_KERNEL for the
> replacement array.  A request that grows its wake list can therefore retain
> memory that is not charged to the submitting task's memory cgroup.
> 
> Use GFP_KERNEL_ACCOUNT for the growth allocation as well.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/waitid: account multishot growth allocations
      commit: c67911f7fb426df888ebe51d4375303151e3b549

Best regards,
-- 
Jens Axboe




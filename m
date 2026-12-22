Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963576;
	b=SXBwiyX6UO08mz7t4IBmqhadEPxtBI9WB5ectDpmW29pac0+jEOc+w49SQET8eIGhXDl
	 SnXKaepV9E72C1XL6RVumtAdxi7qe9hkClBnoy9NEHh5cHe8+YKklgvfdTr3xaIXvNUsn
	 4hOHBhYWIXZQUUls4KrtVp2oES5uKpk8TA6nB9VEh1lgEQGwTTjNi/HjpgibHP9tpM4s8
	 xyvaTCSAXE60hIohQIK5j9akh3nynaWCGoSm0YsThN6lUsQ2bprnE7o+verPAEQzhJyZ+
	 yNLsVnkFLVqcpOnOukwKhKHtWolo8FjDKSYUt9Vc3Rn8n5DBj8k/Z9H77zjrTAqK+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
	b=05WCL0LCc857BVrFlPFVWps1QHiwtkMAZeBpa5nDyTU+qd7fluCw7d9zTedr42rTk6Jw
	 UZgJ6To8oBTLK9Ds3o2CcX3mYCHRU8zPGsxbIkge/w2sxuPsKkSmMgUBcs2bH2o3iV+Zy
	 U0vDNHsyBNaBjQr/1NF2E6jqE36k+geM9IydSXC9obKj50kDez4RQuUKRlDEqUXSL40i5
	 wv1IlLLu8yNjYnoXL+Bm2+Yjj2kGHnnefuA7aXkwDv1pohVdXulxFlQZOVazavdnr6rDh
	 LAFM9pMomZEtFAP088IlsFINv9MGn5sDc7PTjGeNkshUr1s8hU+HT/HO1eGC7rm7Thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CBE606A333
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1035830c88.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797963574; x=1798568374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=lA1vkWCnHTX7MHGNTn/XAO7Vrivfa0uWJRAHGb9vxC4OBOKpUlf6eo9P9oqd31lUzw
         oVT12ypaV5fV9lOKmwpYf9QF2bjyrh6ygG9zC6Zau8GLqsg22TeuAU+y5zVHafowQO1+
         zwOk4Fa+DQF/waOJ/YZ06dgTqQWDkxfM+4lE1GW2XfYmw2JC9oqsL4ryViwm5LR0JybN
         mAybcjjvMz3IjNfHsSr/N2XP7ea6WF+e5FlPXa3ir0jSsqLppuEzadosrcpfEtWJMayJ
         hCxHi1EfLk+tvPKzXFcCub152EAQMYtyOjF7NgLXGe2rr4nrp7CxeGEacU4EcvPKmm2E
         Emeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963574; x=1798568374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=ZlSp2An6Quf7UzdPmtl3/TQviHqZJ1FjwwLbU+AAWGVcR0bLrOWddj4mBIdI2cMA+c
         5oiTj8hVKfUc6HvnMIbp0UBp5zfOaP37hlAZw5/eGCURpLJMElJ6nDyBR574IrPfEmpz
         VfEngD6hOqHGGJHd8NnnaZCiJIAA3/N3S90HnDIu9s23I9F+t78ker8welQGZ2HlnEiB
         0XMFXI+6HwIu6RZ/YVn0yF+xMjgcMnQ8fGv73n8VqdQ6upabrEP5GsYvC2l2KVhHGEwj
         iFGiLI/kh67P1UUGn7TUPSgzeL+aaWRro9stCdFieszTIL1xwwjxbP71X0VG7yNRAd9I
         /Zog==
X-Gm-Message-State: AB4q+uH6k8+kX05qhkIZdBtwkTPpy757HIzAB8b8PobF3DDL9okxqxAu
	NiVR6M+h8Kamys4dj1d1l2/WhRMDCQKkSo/WKZZm6a9EsMvIL9gOFZZPpjchkcuRUMI=
X-Gm-Gg: AZFdTZdaBG4seIr/qeZ4eODMmRU/1TKSsS7qLkD2qBva3uA3VMjBt2DQJyiEeqKFTWY
	ad1cc5o1d3pbpbX5HdIAiRs+CYdSqdnmJFDot8wsHWU3JgvDFp1nHcfIhPFvcjpj7uvShKctElZ
	CtJPhxa7tXsvnsp/e2G7LDM2+h92v1hgnrPVd1oNO9itnRXbOm1++deRRxYTitzWFIzP++lLEqu
	CAkc3uZBcCHH5U7UH2fe7cll2E4p1Fq965GWTohB0GMtemLAiW/S7+6xFgb9XMdiSkOrHvzFXeX
	H0JVAuddFGxifIcDawfhOn4Jo8KLKB+i6Rk3mf/wOck7Mc/Bq88gyTLLzjskW/lkpJzIx7KKm5j
	+SNjCUhpSU8kquC0AqN0zHmJC0b4iG32uglucPvUI54jbtKohs6EXxrHp1lgHXSJ9EzA6NDbnnt
	B76b+DY/rBAolr1vZx9FzWx0uEVmEgdHkmpbIoRHw+YCSXvYNJgxCnhNm5ieyVGCwxZbGPQ78/j
	GXr5PjWQJbXvb0sy45hr6rm79RrkroDGC/+q5ZVmx83kT3jhs4FGhexP06j/TVuOc6JIejatZt/
	yamGXJu82QT6iABf5BwKfHVMvBGqQRohEbXDmrwh7FSAe03gzB1pGt8ouwmaEv/2+Zve5vzGAcb
	eYachveLWygJme92KaVX2Td30OgSUTdMvFk3vFVPdp7LXB25ZCUD0bV3ySz6LZzTQjyX/Det5Bb
	M9Cc1QJo/i
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr3410139eec.12.1797963574427;
        Tue, 22 Dec 2026 10:19:34 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm3059975eec.0.2026.12.22.10.19.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:19:33 -0800 (PST)
Message-ID: <492f29db-aded-49be-9133-c07daee38cf2@kernel.dk>
Date: Tue, 22 Dec 2026 11:19:32 -0700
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
Subject: Re: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large
 zcrx and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 11:16 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset collisions for large zcrx ifq IDs and
> provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
> region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
> returned by the kernel fails with -EINVAL (and some larger IDs decode as
> another region type), while for pbuf some bgids fail mmap() and others
> alias a lower ring.
> 
> Both fixes keep the existing offset format and cap the IDs instead of
> widening the encoding around IORING_OFF_MMAP_MASK:
> 
> - zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
>   largest id in the contiguous range whose offset fits the 11 bits below
>   IORING_OFF_MMAP_MASK.
> - pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
>   IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
>   kernel mmap offset and keep the 16-bit bgid range.

Looks good to me, it's what I had in mind when I suggested
simplifying this.

-- 
Jens Axboe


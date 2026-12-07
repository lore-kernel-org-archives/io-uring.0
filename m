Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665183;
	b=i1d1a7ngpEMxxRkCAv7fuJw3m/9NXPRaXsPHDw3MMgjdB+6eDbatwpGJ4/kRMyycgCPH
	 MRTVJ7Yo8sBOdlDa4RyzmMLMvkCHMqYevHU3PtskvigFdupqmdN5SiqgKwY9sLBb2hCH9
	 CCKVdnPPgEG1fqv9c0kv5+/Jcb1FrHWMHgBYYdtP/ssN8ye59kUU3meuCVKmSbJVv9PTJ
	 0sOR/SuUKQ34SAu6/u/apHAa5o2SGavsod4R4tkFdo2V26iUT5plhoQxLpCf6AGrLSk1a
	 mJ4nhJk7QtWGOZymhT9Oerl+Yw4BkAuE5q2rUR+FxqkhhbA0mvkvhbRAEnDEXs7tX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
	b=1CNiAYjnFzfWMMXq1zyas6VbbDvTCQhbe3hv6jD5MaIRAIqudpTUyq7o5NgmNw0GBtW7
	 raB6Ngr2nmdUsDtJPAsF1y5o0UJyr4LbG2zUek1d+KO8q3eN3f6J0mJjcOe3KJas6rEvu
	 q8WorTPgETzHxOLihonghYrkrs/z5ZPZUdz8GYaIscR1wabssA0oay6e6LMRQtVukVq6+
	 +MuFZJsWWUMoj2J8zX9KsI+gLUcncHbzYBMbsBEobP1aTedzxJvZxXOSPzTaCTqe4yI/J
	 cdL0E0HnwVgFy6jpuePAgsRmYgNhbXEM7xwc/4KAIZT6XPOgrpAK0gAmvQsV5r4kJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NoFiDhUo;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A20606A692
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A20606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NoFiDhUo
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so5010297eec.1
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665182; x=1797269982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
        b=NoFiDhUoMYdKsDDr10OclZVTi+VxnTVDmLT8RIySj/CYrReBXPoGrCTwAZn1zuoO1X
         ZxZJd3G6zsBQ8MNR3eHpYagVV46pJv5sAF/WJtScvjwY7k7+MXDyIl7COlAIB5yqBWK/
         t9O8JBOtS6813O9yXGRseFeBxBBP73ef2S5T0QjwXTseiq7NE8KYWmusoZbXi6SA6Jti
         AKC5TAQ1b8G/jllFrorWV1AfHaIUsyOX/xab249ZM2AyDpDSg1h/0LyHiOTX8117ipQK
         cGklqNcKVVymdq9Nn2NrIX+IVvBEjbnqyYHiOJUrpkHwMr1kfQ7n3QDVa6UvS4ZJ05H9
         2w5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665182; x=1797269982;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osxxcXKEfjOEzH/4uLCDya5RJ+RmMJjoMimhUJM+7eI=;
        b=OFHikxgmPvuV8ZzgLfEBhkmTjEXrrhkn9s3RHY4XDSP6I+0W4LyaMMAzyrKzcdCpCz
         3CDt89f/j9c8FD9pMnvMzyFKR+h/U2g2+ywwMMTYctj8eCSjaOoC86d+cEexRfWqVCCw
         gDnabtx+XkdojvW3QtMkDsUqsKi9Kv5j9hfw1ktzZfhKcJ0DRwQE/ffDdcgkX7b/C6Zk
         JpgNXbRJUIKdt1Aegd5cfRt7VTKMwH+YjQeqCpvrUr5ZaBNpciGrpMLk3+O8rl13m+xY
         ZT6BTMwVZCaTWghuX04WgYVrvSqo8WawKPGEgZje3Vn0lXybXNKIY2PalKQ4wYz9Ihug
         bndg==
X-Gm-Message-State: AB4q+uHmCq37r1bgT2UvIEZMAbDs2O0VCAy/otdOtuEZ92GFpSmT83lF
	ZZON0yPv2JpBJjAyzcVG87L0IyXM2/GA+nfy9+hrZ7KJMuSM34rtHDh/zcghqz2mTF0=
X-Gm-Gg: AZFdTZcf8D70J9UI/bDKfgCWei+TZZJv6+M0FGUfsC1Y0csCk2DDyLPaMq/3B4c/A50
	DeOeMK8dhceMY2IUixM1vy9OS/8bQNs8xIXPaH+EjqBd3OB2T4ZcTCzBbIg4L7YKj4XqF9rNq24
	hFeTiaPYUzQZ58rRn8cm8SZbCpkksK80bQ+wnUBoWmeG4Q3o3OuIObK7uvRSecEn7l0/nnBk5ID
	nYU5eEac7ngUxtM7tDz6sDpgVPmcQJJIRpPX2a74l7G7PZO5XfNJENjFtZp4hxcFmxphZ9xKhsw
	ieBNw9hxPHwDa48DJlaOjtHFpOrPvu9kMkTcPtQTvlQeSuBrkl+a562ohxTCpApfepFKsRJ69aO
	U/qmgytv2IAZU9LBpTb2Kwj2LUIndkYDBorkJmqU7BTcgpHyQS6U++yYwmh5R1E/N7STOpu190H
	hqB6RYEZOCHA49xkEGsprtjAl6XKgRtY5SPUH2H8qGK0XfatGgXAlraPE/ANsQWWuxm0lkCgdvV
	LK8YbTX9JB9XI7H7xB71SVc/vVsvjEJYnGFomKLzz3xhd3u8KoxbcZVBd5Hy1zdWbaU6egFVQB5
	kzWaAwhiYNtaZHdHEmGpbPOs5ZfPJ31jDW1dlP7nqAiYD5x13aBLrG9pGElf461zmB/ghaVaz5Z
	oUFN/+2YZhswIjWU4ltmYioTMK6tyU0iaUeaHQYATbZ2QRfMD+A==
X-Received: by 2002:a05:693c:8116:b0:373:5561:8d06 with SMTP id 5a478bee46e88-3875220dd6dmr12368899eec.37.1796665182227;
        Mon, 07 Dec 2026 09:39:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm48710880eec.19.2026.12.07.09.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:39:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: asml.silence@gmail.com, Diangang Li <diangangli@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Diangang Li <lidiangang@bytedance.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
Subject: Re: (subset) [PATCH 1/2] io_uring/dma-buf: release the I/O context
 before the target file
Message-Id: <179666518157.30850.14311944210899461205.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:39:41 -0700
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


On Mon, 30 Nov 2026 15:28:36 +0800, Diangang Li wrote:
> io_release_dmabuf() drops the target file before destroying the I/O
> context. If the final file release runs via delayed_fput_work, it can
> drop the importer's module reference before the ->unmap() and ->release()
> callbacks have completed.
> 
> Release the context first so the target file pins the module throughout
> teardown.
> 
> [...]

Applied, thanks!

[1/2] io_uring/dma-buf: release the I/O context before the target file
      commit: 2a959c01b692c56c95867f252dbc8ffec5e2f769

Best regards,
-- 
Jens Axboe




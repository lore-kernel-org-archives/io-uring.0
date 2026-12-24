Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124639;
	b=Pq1N3FkDotS8ISZsviJU+rbPUwbrdt4PnR6xYsiAOt0N0fE7OLNHbimbquFHCvVuzQpO
	 23oJHcOst5fLGk5S50YbRrkwBEAoxfcVar+uVQqG1AtQg66p/88YIafQCulL94xUNR9RX
	 3cQgiQSAY9NWVPnsWwl/nWRpxEWAzva/Vh/6ZcniJqwaOTOtVZYtZ5w2XS8NnwMGnwqLh
	 3fu/N2CbpMfJYJNZj0wc66DRoON0iLnlHXJlFcjI0gcUyHnGIWsxTNOcrewR2K2N0tcMp
	 k13vrpmDu0zlB6RyUk/Grm79OFPGglB7f5f06NIgLZB8RQap+Qjxl3DM+0B6MWvIW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
	b=o6uS2XEuQ9Fw5EuhCoJClETOrchYow+5ES8pAxGolVvnBVX524remc4hPr4bPaXFbozu
	 Bamk937tZTHH2JpoXUm34E38p5xSIJOVaDS3RxNW2eQbGo8nGarxkX/VqzmshlWPFJKhS
	 yIS+KtgAB8fi1CaaCHGUQWZmD8SXdlrrSfkeo0Ad2P0WIJXUdxQ/5Gs90FxzpdzvLQw4H
	 32vt5OTdEByeF5g1A4AHL8/zREQECzDImYde8NEbQX300ScG4qmv4X/KbzToWK2xMYT9K
	 RaCYqIQccMFSu8DMwVG771tOf8j+SNjJ2z8tjLw0xyiyCokVn188yhTHyfsH0q2kWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZjdXQC5y;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65655606A31A
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 15:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65655606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZjdXQC5y
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2064142c88.1
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 07:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798124637; x=1798729437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
        b=ZjdXQC5yPVcOxjmdMG7NVWJV1xo0rwVlj9qfstCSmSQsnYGMZMp4TUym6rVh+FNc24
         VqbrqH2z4+FbRBbBTdra7KCpmj+LLSW8JtMK9XPAfxPZ/DxeoP8AwTHS1+9UZ98FMHg5
         usWe4NuBWaJrikYNgHtABiqms6VaimrcpjJgCTpoINrXJHWizsmA6fspDcCBz/5Lotsw
         L5LD/DFxjXWPRBKtr9wlhjoZ7Kv6ts4F+inVOnZe2Ba859IvZAD/L5QniikbhYg7HDeB
         FQxLE2N4WBU7gOOUwHmQk7ytVnq1tTcq3sn2Jsw0PlLoLwlViluLfTsqICs2FuYD7q1L
         pWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124637; x=1798729437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
        b=FcNIgVZnWowVmMjDvW35cfmhqW6Z+EmB2LKUKiAWxt9ITp6oj/Kr6Xj5z5ZLhS/FpA
         lA4feDTMbEP5A5h3N9otebJYc+x19T+jPpWz+GzJZWr8bqIIbwwL2doqpgL+kZ6Hc110
         vZAKAt6IqEO4If/HtrTYvshNGGvg0LOYHBbsqgzs64DHIxhp0NEfFznsJqp1DNkdiAQn
         DgKXCnWJFGKcaH9f9CJT/j2G7Ue2xTjXrG0vzMwiTzaWfuOZzLkIXqfRBeXghvbjpEaQ
         IlmkewmRh1VL+l6wk/U1Uva3Y+9aoxEOIpeDa9xk4VS6RQ4Ib6fatYYogGTpypzuzFg6
         vJIA==
X-Forwarded-Encrypted: i=1; AL+hErFERoubfqLa2EZ/uBVFQAdGZjRHyhxI5AHVJkavPd4KWC+CiF6A3aBAeHEcREIjixzhNGNUetsNJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSsJAJpMIzO5H5kz6TQ2yHsF+Zu/4EjfhyD5aAs9FzXRLl34Y2
	zXjfW84QLQ4m9wQXUgtL6mK+ikP2dun2uK7vT9++EZyg6r1uVegxXvChx3p0OVs3KLY=
X-Gm-Gg: AZFdTZcNKxabsRsir8qGiD5vBqKPWFjgZR01XBd7ijroNOrHnDu1n44QxKdwR3Rj4bF
	IfNJtAdbxhjR/1ErUaLLLBTQm1G0GTu44xXzhR6uS9VczAQyv7IjpRszymSUjZZmD8vhjkhb1d1
	3Rn384PoRpRf4vveDzBRw8+BlWa6VqZpCkgpKYCHOYd4n1CPcsNpsigAMIb7teuD29MeMhhH3pM
	0dpw2I3wZ6S6FN5Cg0qcXWpptTik4KyU216KG4sRzytq7VWXnpyAC9UJQwGb6R0L6EYdIkkWuCa
	3tYZ/x6CJz0E3uTGxL3nSXBnW/4btvfkSVINcrNktOMsezIPugSLOODvJBnuTHWCvSwJaevuHVc
	m8huTAtRViFAjItWt1xqtQ8PTMDW5oxFZGoGJHhgtr9+h5Fh2P+nZ6HhUPDlrXJt2CLyahfxtr6
	J9lozSzfI9sby4jJsP6x++ekheGh5KUkw1vDNNRZsFiKwmf2o1jQ5+NfjTIcfengUdm4RETQhWb
	DpFM0iLZrVYq5jIJwGqSHKqxVHAVQCq87GPD9h50DQ8E9f7hZUGzdYw4c+z99E0Jz1R28b7eMfx
	w8voUvxvbnlqS/ww29Yd5kUmQDOXxqu1neMZmPeCYAVsMJbSunNmZWw0heTMjeJ9bBitm2zhyVS
	pHLf7rNLHNsV8OU3wX6l05uUF4aQS8J9c5HGgPbXSf0qkMPZtuYed1FmWrx0MIdRz1g4qdDNJ
X-Received: by 2002:a05:701b:2304:b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c9b8b325f9mr8768222c88.25.1798124637116;
        Thu, 24 Dec 2026 07:03:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm49501053c88.3.2026.12.24.07.03.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:03:56 -0800 (PST)
Message-ID: <f37b4994-9b6a-4367-b7c6-3118d1ae5c34@kernel.dk>
Date: Thu, 24 Dec 2026 08:03:55 -0700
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
Subject: Re: [PATCH 6.12.y 1/2] io_uring: avoid normal tw intermediate
 fallback
To: Cygnus Qiu <eritque-arcus@ikuyo.dev>, stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, sashal@kernel.org, asml.silence@gmail.com,
 io-uring@vger.kernel.org
References: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Thanks, I added both of these to my 6.12-stable queue.

-- 
Jens Axboe


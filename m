Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585847;
	b=Kaj1vSf+G6WIn54LPu7+ro7OCQ/DPLh297hWLYtEBPHCmmlpIxPN4yWwdFl3GmSd4kmM
	 h7PGG4Jffil/dd8P01wqBfQXZnfs8Z6s2MFdSKKQpkJ560tOUzghjtK4NwwkO2BFwMxNO
	 jAXAyUpRvFbGMqlES+Ysw1VmvZgFjDmm9ILHHurKuiliffsmaOXI1RxEcStcOotBBaRvz
	 yfstiqWXbV5qboHnn5Bhg+stmdzJlpIaHHNGwPoy1gOAGFR0kHX70Tu0pWeZpLiRXE3ng
	 ZFWJ0p9OAgcE98EG+b8g0ytw5G+eadRJ53tNXcIRjso81lsq5bPflRG5pzj405mtrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
	b=leTPlzLiQIvgwkDrcXHg7cI7h70UVWroY7rLxFs7hSvwG/pKQfiGS7KK98f6u5UUW41r
	 TH1sjf5Fp3Y3GyEt/qTwlL4EzMjQ/sunAISoFGtZPktKzDLHHw1RJND30FY0B0h/v9Ia5
	 c29lmMdhXhLPw2cD6K7ACsQ95ZJIvw96aUmkwSnmtPjO5VhzU6cUaZtWBZFer1DW4VeXl
	 AziFo0KK1v54dUu/luuUkFhXezJ11Vt2yX64WAxBFb2XEf0SMTqjKDFcRRK9Pefkw6mG5
	 YWPrB1mxEbgabrMXVA5ywcwzgOnAAFUObJb2ycYRM9HPca6dqrMZvRu0S29Zw3r4q/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qZn+BRLo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9977606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 23:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9977606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qZn+BRLo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15816765eec.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 15:10:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798585846; x=1799190646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
        b=qZn+BRLo8ZcB+5rQrRhV95rQI501B2XzmgNKaxS/FeYSwen9JQ1EEeewO1pSw2fTWj
         Ox4GNdIHnxowlNxy2adLDUuvVlg/YLhLGdDtHPm0isyAqC/j7/SatSj1CLIOe0b6Cpja
         JoycFLA0z2P9Yv1jgoGakSfVw7XeA03m9HLUBcL7XBINKBeZWS1LQoyuxAz4+LN1KjVm
         NppWWVgCuKZdZEPN5AnNW7j2vf81lRo+absyvpw9arSXZWmuX4bSQ22OmxRkciLrRv4r
         hBQrPJ9JPUe8nyYGiKDYmD6vjav9Z4kDLpu+xb9pZKzjVM7V/kY/TDJt1huG97L1dB+m
         QsAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798585846; x=1799190646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VO9tAscP7jiu/vZcaj4SuFG29VA1jd6464I1wDkOcw=;
        b=p30y6YsHyi+vhbnIDjXklmTMV+0b7ss//Cm3yXl69TcFFm859ok+oWWA7mSVp0e19R
         XewUfGrMotDyh4Df4Q8ZOrHi8f3yxshiBLdMV6AUAdZFz/btwOMIXHvPpIKEUBYMN8sW
         wwyO7IM2NR1/EogAwqrngWpmRPGQvcoQ49HL47dnZg60yyhUPnkojdgigcH0r8g8Uyx0
         Sw8IbhmLgYvBo9E04DsVG1u/2MaYVikP4NKJXpvYub0y9OR+wzA70yGSg6ZseasE335h
         js8o/aAvUaJBwdL/H0tW9+jXl8U3KJxzV893VbzGBX4/67h/7nSlEudu+V4muExVfji5
         llVw==
X-Gm-Message-State: AB4q+uEA20w8sAxmdKmSfqj3gYjAPugJfDqyzef6l6StQN0Tu6EdWE/K
	lGBhVlxFYhkS/pWYhFyHcxK96iekpvWs3EDb57xFy51mvE6XPjUUIhLCkJVVrBNC6sc=
X-Gm-Gg: AZFdTZdvodPKZGan5WMUo8NmzY5U+ia/qXtMH/xBmpCCAGbDOkSiZGAaG/MqHcnoD6s
	C3KXYtMQTeg7FYaq76BZvi3Ug0Ovw6BxtSoelun7vltoQfG1zgt5iWrxXxvYcqJjneefPyIzUUR
	X0XpvXP+eD+xqcczHim8WKMTXYiM8zHw7a81aXOJU7xAzJukMnAiFcC/ZVpsewhPTJBdp0A1WA6
	NHImuyHgl3PARmfK0FzOellIMU3hFDNqjRn6G0yLrGWkXH7bcUUY2XTSqLSeCID62a7UvIzU6H+
	VzE+dc/d8Wag6/Ml6Yyhu9zBz99NROXG0CkRea8O5QqcpbLAGUPjc5EGvF+Gwl048b20FfOrbXN
	wEITe8areFW6aPgWhAgqt1TM4M8XTIgRe+lDJMRmAo2aYmM3hfGc9XQpIihKxcPdZ5/eHshCA91
	aLQjQ/TfWSl4FqhRUSZYFgMezJqsgh58dCRSyyYQNkOOJplvT0ABqwU5X5d4WvJItKUMFmr/lIk
	bf/4HnFQsVl0AvwcMpyfXu86qwkmAreXQzmO6YDAC6tOhDwSDoQo5EXe2G12t1l3yj6/bw1OmGe
	40wOVgHOjHbfLLcHPC2nb7Zqvij0V3zWIMscxyUG/TFWCdVBsSX36OVOuYm7aomkRUBLZ5rhEpj
	hgDEofrVOzNudm5fA5cuNd7fx4MCYxh/GPRPN5Bpq8gXqsFoVvUZt6kz7PjQr9VniBg5Srl8E
X-Received: by 2002:a05:7301:9e44:b0:38d:48fa:be6f with SMTP id 5a478bee46e88-38d48fac1ddmr15194471eec.20.1798585845970;
        Tue, 29 Dec 2026 15:10:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm47880758eec.13.2026.12.29.15.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 15:10:45 -0800 (PST)
Message-ID: <8b81d526-e94e-4358-aa69-cab85cc3f0f6@kernel.dk>
Date: Tue, 29 Dec 2026 16:10:44 -0700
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
Subject: Re: [PATCH 0/2] io_uring/net: fix MSG_WAITALL receives with MSG_PEEK
 or MSG_TRUNC
To: David Zhuang <i@dz.ax>
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
 <77c0739f-8cd5-45ea-ae88-65b778966f18@kernel.dk>
 <CAKK0itdMW6M3976e5bvyu+rW=J3hisBdiBfRSJXGDNtEhnuOkA@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAKK0itdMW6M3976e5bvyu+rW=J3hisBdiBfRSJXGDNtEhnuOkA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 4:00 PM, David Zhuang wrote:
> Hi Jens et al, 
> 
> Thanks for taking a look. That Sashiko page is currently showing "Embargoed"  for me so I have to take educated guesses.

Ah right, it'll be out tomorrow, there's a 24h embargo on it.
Basically just to discourage quick respins when the review is out.

> Since sending v1 I already caught a couple of issues in patch 1 that I
> have queued for v2:
> 
>   * Keeping the retry when SO_PEEK_OFF >= 0 still loops inline and still duplicates data on paths that ignore sk_peek_off (kTLS, BPF sockmap ingress, TCP MSG_OOB), so v2 drops the SO_PEEK_OFF exception.
>   * AF_ALG ignores MSG_PEEK, so skipping the retry there truncated multi-part reads; v2 preserves the retry for AF_ALG.
>   * Mentioning SMC alongside TCP/MPTCP in patch 2 (no code change).
> 
> LMK this is what Sashiko is unhappy about - and happy to wait until
> embargo released if that's easier.

Jut wait for the embargo to end, and then you can do a v2 with your
fixes and the sashiko ones too, if they make sense.

-- 
Jens Axboe

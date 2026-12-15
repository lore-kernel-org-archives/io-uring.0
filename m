Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354964;
	b=JVaHKWzFWREWQMB/myYqMxB3+c5VOv7OsOjlyHS1/gp6rtbmmRAbZ3LiiNTYuZr1mwBM
	 UQex6qTsjJZrIq1MjywQQ+/WE3uoMHZ79wrjULKWtmIgKEynAbf6np4hsv8Ho7+UBoqtU
	 zhjUkcGKheeG4aLVzLWNQahuVNlTuNYaVnIWs4uJBuust9RpDxPqe7nNBlOhyG74VkSs5
	 bcYH54Q3+WlTQXreKzZmoHqvewdcO/uMXJlQ1AZ6aSKqurmVXk9oBhzKrTy80CkuetBy1
	 b406ZP2ajGXu/lH3NwOKmszg3NwHpWBUQnfDaKHvRZyk3EfAHhF7QhV6rhSsAnwtQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
	b=P7LtR8ZKcDTs5OkF0gFrvU4UXZH3jIhQyFRvvTm6XreHqHaMzUvksojFLLHsJwAXgWDg
	 g8hz4WQLX6azT6ntzDsF2qQpGKfJB+5a2J0X6pqCfN0dOUdeL3AClQoUgcGvBKspkxISw
	 MuYaBK3xN3oDseNTQWyuUhfPjFmQweS9NUjIMHVhkhET0zER7GIImvJxCs7e5UqvIMkbW
	 AHT5uuFwAsqZWKVA73xmy6u5ctq8Ldd5Yv9woLNZkQ/fiYds7CeMyJVe6rLpnY2k+KdV5
	 bz3CluwDcAR1lv8Kiq7Px+zPvn/tNna29v4ky95DpOh1xg06oos2F70dVAmDPQ2gYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jlNiHpNb;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A298C606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 17:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A298C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jlNiHpNb
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86588998470so676027a34.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 09:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797354962; x=1797959762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
        b=jlNiHpNbE3PE5kS+GV6c166Y3UP4ZGhGiiZ4C0qzTFj1IL++wpxD5JcK3Oi0H/sG95
         v36oulIOLGvxixGrerDSoRHRBJbjAT53PKVheSpNfj7YB5IB9VRoDFcrkJ9tzvg3WM2q
         s0QJ80NnUmsaOAglTW8/A5zqhXAiOcHW/ZjQCRmdDrg1cCZD3w5zZ9Tc4BwrdNZK09T5
         P4YXqq2eYKHo+REPJkKdwBK1rdg7HCx2osJ1QcLygXgKhecCRQ+5V30Y3xKyvofE77Y0
         NeCGHcvFaIqr/5p4CtbTQ7ewFvVB5vqX997hAnQZtW35QnkXWnRjvEct8yuts6gxR9CX
         N69g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354962; x=1797959762;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92/UIACZZaHNmYUOTeLRItgRdkQGWJY4uQjJIArr25M=;
        b=giR2+0sCeKClS31Sfpg4iOSbJ3LTpr4zdde0kXtKPUHYGiH8qRp1olXwzH5ymY4scc
         erdlcvSUTyfhnhXrdCEh0b2Tm8rzxagD0PkVvJJx0xEdTR/Fn86DJRa0ohI1zGOwuWbI
         9CE4WA4EXB+VB1VT8qwdOkDo3MC9zEOrMnwPGkYHtCMkcek7SAlqRBLIvYcapzzADgTo
         136B/3P/jNWJRWFXYcHfzsXAuQPrEgek5rpRVjlJRSm/+Ib6dGXeG6x5qFUmT/zMUZdf
         /vBc7hYrfmb+FIA4If2SxD42w6m23cAL3IC6D65/N4uysY3o7MS01ql9wM+pAPZbJ52K
         YDbA==
X-Forwarded-Encrypted: i=1; AL+hErGsrNr4Ko62RYmtUkxO58ctLI/0y63PQCXRYixQfeGc0K6RbOIE4pjQJYcEBrJV6pAdHpW5DJ3moQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcBilkFC5z/Qft5ORnnMDd0FKqxuWwp245Nipg1mEUfEEmzl1R
	HBpT8UwQsNaXfRHOoJi7utZakbnKewGHKDUduTSQbgc9AYWiQu10xmVyZRRKWBiH5w0=
X-Gm-Gg: AZFdTZdvR1XeoAYuQSpnKBvuI6u1evJnpKWGkOs/1/C9HvAy2JNfnk2GIsZnGjZW1Kb
	pJBlNaA43njZntc6cHltwfjGTD7y07H2tpQuDNWatcw4lP6OE3n9F2raYc7OX6m4Cm993jIUEuE
	2+EHZBRovfFAk+AoT9qDJM6gxRymnL45ZgNBulXTdBzRqm/gjOfj1D0FH3IfR2QSMNbXEMuCXqJ
	sUpudliDCLzq18TgeSc16+B+v5MkmDBs2sdrOw+fp681hvBz6DSdkc+RCm2VFKoZj+4dlFxYp1s
	dYLEyvLEaju0RplBRPkefTGxmSMtDbKYkBgU4Y2fwG78PlntyCI60vGqjaa2JghFf7yFprvA/Vg
	cwwHkewtMLesGo5jqVf1gaF0Rb0EexGu8kvGqNnyl7ET6a7nE6HJIO6tc9vpWPZYOkm+d1VkavJ
	wXeZMst3LxeNIAmqtLApCRrcNYD16A79ZsON4mBedJbUe4BucRYGkq7qGitJSWq4Wp0cGRUkxgM
	5AOZiKLWXZgP75mwppao5rGK5kQdoe1TR8bE/xbPlIbFAaXm9LIzNutuW49VjFecPWARpE1P/nk
	Yrb/VQ1RssQhClxKtkZtHlIlT4bahsFfYQpVSr+wqBjHnfWqfCN0las6oPMbSs5DIhIIP8qOJ1k
	x4c/VcNWiLsJ+2gewKLGy/UXOmLsDU2l0x8FIEZnzarIK60AORO8ETTafOP0vvzPV+pNo7w==
X-Received: by 2002:a05:6830:439f:b0:7fa:5c49:523e with SMTP id 46e09a7af769-865799413e6mr2742790a34.23.1797354962499;
        Tue, 15 Dec 2026 09:16:02 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm2454754a34.10.2026.12.15.09.16.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:16:01 -0800 (PST)
Message-ID: <cd78f0b4-4a55-41fa-8be7-f74eebacec5d@kernel.dk>
Date: Tue, 15 Dec 2026 10:16:00 -0700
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
To: arsenova@a7snv.com
Cc: asml.silence@gmail.com, haoxu@linux.alibaba.com, anuj20.g@samsung.com,
 mengmeng.zhao@linux.dev, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207112821.1026630-1-arsenova@a7snv.com>
Subject: Re: [PATCH v2 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP reissue
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207112821.1026630-1-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 07 Dec 2026 11:28:43 +0000, Yun Wang <arsenova@a7snv.com> wrote:
> The series is based on io_uring-7.4. Patch 2 conflicts with the
> io_req_{set,clear}_flags() conversion in for-7.5/io_uring. I can rebase
> it onto that if you prefer.

Please resend against for-7.5/io_uring

-- 
Jens Axboe


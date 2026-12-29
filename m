Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551275;
	b=vuYGY6yyTvy2MoOvaSWeAtxs0UYtvpanOUW3IRcCZZhk9l6/k8oFo1ORBEjcijPpW0D1
	 8/AvtTXXCyjLXt0ujujWbpYFDLNDJXl79XL2MZMXSwS6jHIK9eLyw/oDUjk3JKXwrFMwM
	 PzxYqhFKQzihv0egQo0udlRGV5iiPKZCCz8UKsYkdEMRgx1aZjMSMvOl1VWcCtH/9sukH
	 8cxVEf/RMdCpS17djylIm9ADdcFGbKRjrhv42ZA5wctItx+ZDh3OlN1ujSrNi60neL7Pa
	 WieQqrQzP186l85BSJ0o5uNsU8qNBsmrdoo7bgDRIpCUua6mRKfvNjTyTSSbk8oiCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
	b=5cfhivG8lLVnIICZiY8SW5XwdzJKcABwkqw4/9PIjsbgfVg12OFVd05cxkDZR2NFhE68
	 MiuW0FgU8o7LKQ/gPB6Sos4JGii3Idg0UinkqCcIZ1Va2xawBrEsjaTyjdUBWYHNjKR2b
	 vYRXH/j+RZLMjgSq7Jqay1nkMoa8otHFH/+PS6BmXOsQNrB9pl32qZS8xtBZaxGn/rDgO
	 phzMXLmd1Lm84foP41R0KoKrUYN1ZwVIZBYfpXsmpz9Bayl4RzdnC1+JjLdAB6Z7ZSLt1
	 F312kaiJVSJilxdsKK6kDnDVbmlXA+Y7eIzsVEGi04F5eJ07Sdx6hgOsewFu49nSWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EJmiwLAI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82498606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82498606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EJmiwLAI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so8225415eec.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 05:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551275; x=1799156075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
        b=EJmiwLAIUrI9tX702Skspo2m5Caceyh9oFp+2L6CCWdwMxuR+RKqBpTXOEzJT9QYWy
         jPTwB34w/onXUZm8JFuXxO3fs8LhJCTqMdatlptdb8E08bQBB5uYIDkNG9qnmLUmUXEm
         UoJVWoA6Bv9qygoL8Yo5qS4g/3aKoN0VRyJ+qDzFN37az9NSuIlfJHOCPhwT1SfDO5Zc
         omv+OL0l5WJSZZIiI7ekYNORK0jzNb6rYk9b1W8pRericCjQerhJ4w7FVl1mCx0qU/8M
         y2SQwJ8H57VyCRA5vRsfLJe2+TQcJoANy7i+0PlX4TPvlpIVEMmINfj/VWGZQ6caIERP
         DKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551275; x=1799156075;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1FauMDWKLpwbPMuz2bwsecbi+CKIGeHjzBZZOhrBxBs=;
        b=DVu9EyP9vLHAxwZvwzR7ElRd3rYuaE6iW6y3IL9IXb8ve62NJ19mZ9tnR7vCewG64Q
         JR7pWOTyY13PMOSJamOUwv7lyxnlcAMFc+OytrkDsZC1Jhp5EXiFZdv1YKDdQwnsfDRH
         B/GI/HuVsvZCt66Y6iEIg3+bwTOO3AzESJDOJlftowrg8JslJ+A6rbrhnC7VkmOLtZv9
         gsvoo5Mbv7mg7o3X8HwkXAezMkn7JDq0R9Wz7icPoA3hjMi6CUA7Gnw1IPut+VgAkrLD
         pjvPQooXjdfSgv/Syan4LsoOKhkqa8z/JvBO/U7JIz2tNbxYxzoJUxd5sT3hBawq7tJn
         ATBA==
X-Gm-Message-State: AB4q+uGVZmunD9AAvfRS6HvWhKrshbQTc1bG0AghtcfILJNGqms2/xDy
	J6vw5/KOP7XdF+AU5PlNklloUxSiDJb4xkfACFgNIlfzjZc6xGWb+AlMAtORsiFHCPhHUOFAuMV
	hvF3Dz/I=
X-Gm-Gg: AZFdTZeGL8CEA1amd6ufwG2YRth7ldpIzebW+oeVkUPiyw/RwM5MN1NpsR1SQUr2mef
	LIul30S6iC2lpYTONdEG0DaDC/u0O2E9mpz1Vrjf0dScfq6oTC0Fp2DIGlB5cAVDHcpddtfaIzM
	CcXOPSu50RiV1THyOwFrzPPqtLckM8x6irIHa8kd2G6BKCWsnXcmEsInAqYVZXtYo9bzywXm+Ki
	op1jjLdbmDNWa/Ac5L3dMNKelXJ7Kg1YBWVUcGuNyRbCOZSU4SJYDuzLr8yP6YFKfG6pWdAu17Y
	zzxqoGTcqu5c/YoPU/Baj8x7GEfiXGPpOmzLtr83ra7jkfeKpmBw/+wU3uSxJievGUgzvqzuJxL
	RyF6fXpWMlGhTp6wUHGbgIv4a74M8EZ47AdGY5ud2QZKWQ5WV0nY0IGkf/MizhfSSgRQkbHAi/C
	ATjuLFeDS+ylDe8y/YjLiKx7IXiuco31QYfTmToVjjCr51SE9pDt+Cq69QDHnkQcqgOagvgO0Cc
	nXXK8qxlRXm+CDHi6vKrmjRd8AnmXDqKysS1pX0pFpZfBDYVzfFNwLs9dx1gn4AKiiHepvhCDD4
	KaLJOqx8zsYg7H2qlirnHsxF6mLnpeV0JI8AJrJgGItG/parJGt9v9XixKjNNyQVUUm0rXQ1DJU
	/baZ9qL4dVFwsowP+QqPzfiV/msRwhe7wCrik+aVk0q+iHiLcx2mTF3M7EyPW4yvf8KGTfjvcKg
	==
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id 5a478bee46e88-38b14813eb2mr31085093eec.2.1798551274521;
        Tue, 29 Dec 2026 05:34:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm49116205eec.7.2026.12.29.05.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:34:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261228223547.67226-1-dominik.a.frisch@icloud.com>
References: <20261228223547.67226-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH] io_uring/poll: don't reissue a request that is still
 queued
Message-Id: <179855127368.247856.13263027818022224004.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:34:33 -0700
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

On Mon, 28 Dec 2026 23:34:57 +0100, Dominik Frisch wrote:
> A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
> the signalfd does not want. signalfd_notify() wakes the waitqueue for every
> signal and without a mask. io_poll_check_events() then finds no event and
> reissues the request, and each round uses up one of the APOLL_MAX_RETRY
> attempts.
> 
> The reissue is for a request that io_poll_wake() removed from the waitqueue
> and that nothing would wake again. It only removes a one-shot entry if the
> wakeup has a mask. After a wakeup without one, the request is still queued
> and can go on waiting, as a multishot request does.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/poll: don't reissue a request that is still queued
      commit: aa744f9b77bf1b604b8cba9648cd487541c02113

Best regards,
-- 
Jens Axboe




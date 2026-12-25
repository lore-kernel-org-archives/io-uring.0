Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219937;
	b=b5gPJCKFvNav0SIRvLIvVgI/rguleDK7Pp6WuZvjGJpYhiqGa3dbZOWWNNBAaB3IaYV3
	 kfMYYMmKHyfs8yjaOyCiDfljgeSAkFpYRjh4YdX1pLI4EBcSMAI/0l+5yK62xMLaCvtSC
	 STyDKQBC0wJIvN0tBlnt6P6r2h71EHmnCnCBBWMNtSms5psHIJhk1QS+4vjcYp/ARLRfk
	 tmbDZ+NlNhoKIDaPk+3QenYESheoQH6dTCIAZ5jPa3HplwUwNasAqFHMaQXUFtL6ubyXK
	 OHDftrl34ijYX8U4OuMBBHhgsKUyRVRj/EVoJoXB8rvMB4qnhxn4V54OTkCElhARheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
	b=iJS+F/TclSaXYbO/yPW+U2QJO93Bnn5xEkc9vSzS5oVMMzpLP+7zcpqI6bbcvAfRXXuu
	 8Vk6ChWBVuzW5Krh9WHxGB4NcHg/J8tBJnn+g/N5vaOz7r1+lnyCKb9T6LPHYR5DKM5IM
	 OLmSWouzfY/vnaIItg5Yk09HijQKUsPo2jhI6A90f84iIpS1XMT7aHjKlfTU+VO/1fpkR
	 LKMvoIExPAhKYiDfLLGNYjLHgFnaAKhUnfffa3571mIhrmvAf15JqYpuPnhr81Myf0ShL
	 E6aKD8X5ht34AcNJdsaGp1ClCY6BODzDbm1cKZNttc/khDq9AhnhsjOB2khzdYKmCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gDoAw7iS;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C181606A31F
	for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 17:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C181606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gDoAw7iS
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc5aso73575c88.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 09:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798219936; x=1798824736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
        b=gDoAw7iSvElifUtS0XNq05oWxATRc7zFpt+LfbdC3z3QckAGsSMBj2fAcZ2Qg5yv6r
         sqNtZTCB8a4Ar0M30xGGwmEbXd/p6h1I0Y1jTxq9JwYhF9sWiX63dkoZXJh4h4rzehmp
         OrQgiDT0rLnqT91tM97XQjz6Z2UtECUrXpfZb2nShHRH2jvfDjOlXpJyHE9cOcaK2Y57
         orT38MsrUAKgy7HQ5tCmQmZB8vr68ojs8l05CLqz5cTbwmi7jOcxg4/Jkctpl88Z/f2u
         a9LqEUqh9CUOyLU+sBzJuy+6fvsve62WjH3xrtu3dCgvPlp1+4xsyJUo+elPtMWbzguP
         dAjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219936; x=1798824736;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QAQsJI5cgUAo/FDbHjcJ8XV5Yt6zlCIGDiGrFD2Ezo0=;
        b=iqMcLzISL3iD1rK5zW0E5zm2AQTgaA7emoEhDArY4hA+LxdiZcQBi6hy9BWi2NBxts
         QXyG4ESt16LhqTx8anYDyLI6+x9yyQQuwxD/v0dDnCv0Nf1nfxwVE2I+p2D3yzOFCMwq
         nYvJC87gd3YRlN7MpHr89Liya5eCs5hnoAcRYBieGUXfSBKo+KBI7VBEHIHIHwpLh69L
         jo7meQhBFSEq0MoBkEqE4tUhdQjEMV/phEUEntJO+1H/aJ9RY5RJFXCSOg4rUBvPoC5a
         BTLgiF/vhlNGYhVZEU4xaXAChBMXFc86fVqIuRdWJl/J4XIBm3I03DOamE4zYOlnlSQ2
         YFfQ==
X-Forwarded-Encrypted: i=1; AL+hErFvvuU1RYWeW1s6mQw+2lJkhpfSowu6nOGvAmBEpsyQZYOo/b0mW/9VPE6IPmEXIOSEwL9Cj7yF6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF53czVz6w82Cds3IT8d7PWgjq6+LMqzLdy5oUVSbTGGBijrchO
	73lP/demNDM1o7tiXzUNXfR8sE1nyXbb5UhVExHIKqtQSWta3Ib1AGHMyxCMYGoU1Nc=
X-Gm-Gg: AZFdTZfV795escthrvNW7wY8b8zIzsR6otT7Ha99hMnQDg+aKd/VD+F7nQo5z02uT42
	RJF3xqp9xnDwGeHopTBnT7jHGLmPuXULkCDdw3nCqBB9zzERl2KtuTmj2dQ7qFyzdfwtvSIZ2O3
	wIuHCQRSGiQA9bGHrrZP7G9gl+m3kbWa05z+OOHFhCL5FvOkLiGj3zXvuzXE/VliHVDkqcPkKUM
	q89DXZMPPbJ9tgrKG5ILU0353+CgHTR1oWT3wkT4PEplhQL8CBDrqnXo/0wKvYpDYHaWllYRDyS
	gTFVXUX8Rjdn9QBCEzfR3yFvNtwKq6oEKTGTCgvC+R05jOzcejdS7jL/sQoh60ec34/bX2XXbvY
	rVMxvzSoq8Rovgk66oG9Q7jPV29FuzLesQBUJdHemQWmxpv0xx0NUGagJliyBkSpVbKQ8UcgJM9
	aV/+j2XRti5sn7kMmdvaBFKubjhmJQ+ibYcHnYrFf5moYh6m1bQogXq4JtKv5xsfE+mhKs+uKNa
	NoLEGimhHNpZMgcxjpzn5sYaGsAydLIukrNFotPWfpITnnY3Q8akFdG2dH3zF8d0/JalsyQGSgY
	NvJ47+XjrDSoGhA32jhc0CY1NLekLor1ETeNzIrgAsgOozx8yQ9/V0wJ8GaRr6lGtDo07FbACJG
	3TBV60WN1v0LgS04EDxFsVpO0/ceKmj4/ayoxAdFzgQPTZROwbnujB2PA+bCTxUMTn4OXw1muhw
	==
X-Received: by 2002:a05:7022:299:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1c9b38321f4mr11040066c88.4.1798219936008;
        Fri, 25 Dec 2026 09:32:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm60289329c88.6.2026.12.25.09.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:32:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Hui Peng <benquike@gmail.com>, io-uring@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
References: <20261225032131.1539912-1-sidong.yang@furiosa.ai>
Subject: Re: [PATCH 1/2] io_uring: don't get stuck on a 32b CQE in a 2
 entry CQE_MIXED ring
Message-Id: <179821993524.52138.9495029729159071544.b4-ty@b4>
Date: Fri, 25 Dec 2026 10:32:15 -0700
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

On Fri, 25 Dec 2026 12:21:30 +0900, Sidong Yang wrote:
> A 32b CQE doesn't fit in the last entry of a CQE_MIXED ring, a dummy CQE
> is posted there first. Since commit 4f3c75125533 ("io_uring: check for
> room before posting the dummy skip CQE") that is only done if 3 entries
> are free, one for the dummy CQE and two for the 32b CQE.
> 
> A ring can have just 2 CQ entries, which is what setting up a CQE_MIXED
> ring with a single SQ entry gives. If a 32b CQE is posted when the tail is
> at the second entry, the check fails no matter how much the application
> reaps. The CQE goes to the overflow list and is never flushed. As pending
> overflows force later CQEs to overflow too, no completion is ever posted
> to that ring again.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
      commit: b8d0f9b9c426a4a647e4292f1ac5c79f8f5d0244
[2/2] io_uring/timeout: post the CQE before starting the next link
      commit: d59d080b706162750e685b1c94bbedec2396fed7

Best regards,
-- 
Jens Axboe




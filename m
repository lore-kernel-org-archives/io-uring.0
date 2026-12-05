Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479477;
	b=2+5dqr6paaYb1DEgiIgEAB4SjHbXW+jNBgBMYAddUpI8PWOlGdV6ylERC2FZUNUP38Q+
	 kTuSUKUKQ5LHg/mQWXMNq+Lah70R77nzQhcKeXJO4YSYJg7sYB08kRg7+lDkqBqrGtbgm
	 a2X+dKMBQhfUzjDm+kWy/qFoGdqIosSL4NuLBwDtwFYpUeGHQK/vQDHyR0xWYEQBphX+I
	 2Hln7SasixiAzs/6tNNE3wCQM3piSrbz/UTvdMtvXaCvuOuTyyZXE1nyuowDxUS+ixmlw
	 DAlEg4uDSTxq+G7wIVTlZLypRI7WpbZfuKIOHeARZ7mxlpVyKfm7bq6w6X0ynBtVI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
	b=iKoEeX6SpB3qI+z9AySjxTxVFvlQBgqlY5pMp8v63A3Gc6I44HDCSoiFV1Xk1L0Gv3XE
	 vslVM+7YrsX/5BuMWNMaikdUgxVehpYRk/HWpG6I3x2XFvd8en2nGbT/G0f8JPxA2GL8p
	 iIJzBHvflqbeEMvF0hyJsO6aCds1R4k6BB+FYsy6tvz3+CNV+4VGAITqaQfTJ0BnE5C0o
	 BbMq96usjt2cTLH5XyizAt8TmFHAjanoNed92ENSwAS1EQUXosQ3+bnWrcrPzQ/TWbLw+
	 YAHaCbFMelP0ta4RrYBosDnEuZ8S5LYM+4+2AdqByb03vf5UWOVdEe0i2WX1jgUFxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tavVpOND;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EE1606A33C
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 14:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EE1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tavVpOND
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so3673690eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 06:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479476; x=1797084276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
        b=tavVpONDeNOOrOt9TItIx6+8bRknRjLRP84AqCwwU6QKbX4PMgrSeO6jufyg1pPwLW
         2qRMA8PGHm5Qh+fanygOkesmcr2ddXi3KeOVx4JUiOWo16I5C6/YGNKS9nispniAq4w0
         2t6rNSm3y89GYy/U3YN5CKXlEcOHjIV6mWnA01vab071j9wRyCJLo4gBr3lH5GZgLwGH
         JqMbzUMHeZ0tzwN3FlHNhj8q18IMmKCvzrOE+p1Z3AxlCMOqqlnenSMYGVB/xNV8eCGK
         KUna4Awd6lUmYDA47KE9YWHi61cHdiL4WlXIyx1+XD6bySGwn9g0PJfGxwIZlYXIuEqS
         hRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479476; x=1797084276;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
        b=ne3l4Zg4j2r2YtT/pfF3mClrc6S4hSFTNrfSOftw33stG1bDDu9J0duJt6leLQI2mD
         jNv0vHjLQpK5TRjgXP45eZLDpEQ9aj2UHDUk8UZtOYwXCHLCPqkFxeN2kj9efY/UoaqP
         SNdQEeJ4RQyY5SBY1A1qo6NJbFq5jFqxxykcXqjuDAz2iJeqH1GZ29Q7itS2NMQqFLJr
         OXDgYjf/IWGiYDC+O8nhWRZK50OPGMWJfPcsTBa65OMX62TN4A/GUWY2qMBNGZ5quoRo
         3EI1C0UAUdirQRYlFsOJmHt+8bgJebPllgazyMsMzwt3Ubz6sZEhF6eSMsOV5APAUHHk
         mO6w==
X-Forwarded-Encrypted: i=1; AL+hErFVOM1XO+XvqhwbB8fyylG85LMONqnJqWhpxrwgAorjUBhpg+sfxJdg5pBECxGCnvfKMu51RQUKqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFehSN0EvesKSwfFqKlpLIAg5NjK7BmjVaYhU1ppMpVf5au9Jl9
	kllA2lYMJqGMqvBOLxKnVbXd9zN2Vk+c0H+AUAWnjekcLYqoAUwb4OBlFqkiMk1KtOc=
X-Gm-Gg: AZFdTZfM2LUKUQqhs4bk4uHv7MxHn1GkY9qZ5kpGsoVp9vd1ozDGu4UfKxJJ4i4jrUo
	vgrYD+wzRoWzMVBoU2j0szsqxALBIqoyWaNUnu08ezSpxRafNg9Zb8BeBFhVEEzVw/c0O4ryPp5
	Jmr6Y38onMuo3KLh5p9BLbfFW0RnMPKakJUzshFWnVVQK+8KO9RiVKBKyMhnxsjX+MiH3jJ4L1B
	DnQVknIpAflh3ZrcQZvkmm75r7NnHzmfxppAn0MUT8Lg/QWnZROGfefki6TLUqVTXSTwxOBQzSF
	r8g8eAg/jR3zTyvZ4zt6ODXPhFYo5lok6LfS0LljPK/yAVot5LrdF9pWWRemJPAUxHMXZHr0uIW
	AkypNdKcyWWZG1PYJNTzwZ3xS8byCxQNrpdLPAtzHlqtnie8TLUTcmp/xTtcDAvaRYDSU8UqCIw
	gVDYDf7cb+Wr34K/kh3cDf+C2CGcR2l5BHRYkBqlLAjtanHRLkgv2QkLTGGYAO7LU8qaaC9AlMw
	xODR0/Z526RUR/3JxwiytGx8DA2SzGhEhAoy7uLcUr6+08z7dImXv9iCweCe8FwGcY8PCyWzd3n
	wLHl96+SPQToKDdngHF1B76SCViKyhzj2rspx6PVBWD0q6YDgMpE+r/5Py1yF6W+cto1KMUmYJ7
	RbmknSAe/CdrOTHbTzy6ex+vAvGfRrJ0ITo7tMPZrQP44FvnN
X-Received: by 2002:a05:7300:10d:b0:386:96fb:28c with SMTP id 5a478bee46e88-38742d9b0dfmr8541466eec.18.1796479475803;
        Sat, 05 Dec 2026 06:04:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27548551eec.7.2026.12.05.06.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Keith Busch <kbusch@kernel.org>, Nicholas Carlini <nicholas@carlini.com>, 
 io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH 0/2] io_uring: fix compat sendmsg retry and SQE_MIXED
 fdinfo
Message-Id: <179647947496.12625.11332970918377565823.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:04:34 -0700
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


On Sat, 05 Dec 2026 10:48:52 +0000, Hang Zhengyang wrote:
> Two unrelated fixes. Patch 1 makes a retried SENDMSG or SENDMSG_ZC with
> a control message work on a compat ring. Patch 2 makes the fdinfo SQ
> dump of an SQE_MIXED ring list every SQE and nothing past the tail.
> 
> Tested in an x86_64 KVM guest on io_uring-7.4: the 32-bit sendmsg tests
> and the fdinfo tests fail without the series and pass with it, and the
> liburing tests show no new failures. The patch 1 test also fails on
> 6.12.120 and 6.6.163.
> 
> [...]

Applied, thanks!

[1/2] io_uring/net: restore msg_controllen on compat sendmsg retry
      commit: eab4ad4e924e1d46de4c89e70d99f5b0c7cce590
[2/2] io_uring/fdinfo: don't skip the SQE after a 128-byte one
      commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8

Best regards,
-- 
Jens Axboe




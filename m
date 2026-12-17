Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513944;
	b=qzHv3JiYJ8t11Rg0zkHRKWViCUUmXe6sokessJ72oJKAwIRWHWu/7hxbXozXn45antzF
	 YHhQ2x4x16uuaSLPn7vqrNhXbDKP55jrwvAml66SgVUONvFCiONDvzm2zpLEOJ5gskPmN
	 O9VJl5sgHBL2gh0aU75+SoNzNd4xXEuI2a3neaEJ9+6xA7IAUZQkcQA8lIwkOrxgL+UX1
	 PfNBju0oRyRx38DZjnjWyeLLlU3U15HqEXB8znykX2bv4PHvpMILaCWGYOpgC/DVnO2sw
	 RUtJqiVtBBUSrRS170FFomx5igqrPxGueZZTYuVTsOJ9fOEPYtkDzuhmNax+boWhkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=G0xvM62rMnKcUVkG/eYZfIz0aG7u0aOjpQrcPucMV+A=;
	b=CeAQtBLJB1EzciCSWsm4oCuRQ1mfogRGCdAzAii0QgjCSvDLRKlv1mUA0AvJ9b8yUisG
	 dsnOWimxehdvfu8kpXPSMDyAAQnsVvpoyK2AVijm6jBrtmp/+f72A5ZsrwhqvyLpq1irD
	 TRh18iPEnzcSBJ6SmljDzEqNY1x78st5MR/iDgl06vFII7Wj1RZui46/guzgIDBLEbV8k
	 KqSiefyd7/usuMbUBUIskv+vYq4dzXzl3ZWTOa/yyZpoW0rU6BNwwsikPfBgnldjNmhcF
	 mPz2RH3tjgDnW8XiQow3z/WAJFGZADCPk4HfGwf681Qc1YLoHSXvc4OFtRWPySCHNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ou3OroYo;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B948606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B948606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ou3OroYo
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso969954c88.1
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 05:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797513943; x=1798118743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G0xvM62rMnKcUVkG/eYZfIz0aG7u0aOjpQrcPucMV+A=;
        b=Ou3OroYowPEP+5sdl6vHia4xn5gS49Dp+cdWzG13qh16fj/E5DQpdHEZplpmURyGOB
         AHCXurvikhyMXfEMdSSlA0vDmJ/uUI+4zHMBdb9BAOyU/4nlcnq0hx6U8tHtnH3J55GW
         bQfgmXy6C3Tb7JGbj3wtoQyNpPG53H70/iFYaieUyyzYyNI9muGIXp1OCtmHdJVZZwOW
         jTuyfVh4uCDGzsEklcPajlMgPL8ViJC4ocsQn1kD1dxpHSLxcxGk9IyugRXczvccdLg4
         66JkvaBwzoRO7L8JsUDK2KbyRw3DjtluTV/3MNuVVUOP5leHHZMo+3F0jjA8r+pntwqW
         LvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513943; x=1798118743;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G0xvM62rMnKcUVkG/eYZfIz0aG7u0aOjpQrcPucMV+A=;
        b=g8yxurj8dNmxMvARlAOvSvbnzh3gG9UIikonQe1QysXO6IqEm1eFqvXhumf0hwDH1n
         OLjX6xldglWxYDCuyphGwxwuuH9E0ZuoT/g7JkA285lo3YOtVgeWt0CwGAuWwIRMqWse
         dCNyfZlqGcAs9xp7HRt3seZH5almgE3btOfQXT9XPX+FqqeSJgiiqmHpC15Rbd8XzW2t
         MNoB4AL1Xe/gFeAsmbA798eHFkC5KvqsNF65AdLi/aCeZUJ6Rq/4PDhOl/T3iRnSN4aC
         PGj7thpZFVsIOt4JxIMrquBi2z6tCS6CnoIsUT0rRa/45to9nS+TbG+J8Que25/DQPVT
         +mlg==
X-Gm-Message-State: AB4q+uGTiETV7iqtakU/qtmTISMFw7JIujcvzxOoElKNWIhSjh5oNNX/
	/oGShC5XowbfPYxunf/Ddon7fPZ9+6NASfLSo9DXXShryWXC/0fzxTdU7EnDKMQpeOY=
X-Gm-Gg: AZFdTZeD9M4mTsmCOgfz9L46ycEki2d6rx43Kvt17+BHmky96KMuf0nLmk57+F5l6Vf
	ejfla9ZhFqzxlPWsXEZFXRLF7gvOodZ+dL7VvO/uGOrjBB905hsIIXhu2ukmh9EVCKDiE5qhKDR
	x1t/xPVlntHslgro4cnncplJ6vIjNK2ueiATVydplQmdvfizBoeNeN4xcZjeywvzAB5iPT0qXk1
	zt1IUICIa4eC1VzDfP2zgyUyYRrMoFBhk+5kA2bshGJOSffqNlHzLmjBgnR1yY5EVZiJ7OXLk2x
	2nAomHm0mDvhQkI6RMJelTQJqnM/0/8J58lYYeaSHc/SoRRkNklUBAMfsyUly9EcGXFBdBI4UBL
	2kTcQio6RNLdwYLqKWapjUawBXaUx/z+6s+7BNz0gp8ZLZoX9FE2WUUbm5cMJzjHNGJ63VgmCsi
	ACPWcZQP1C9Ha5aH5jgYkxxwsa8RiFDdYZEc/OqBA+butm46RR9n1GNDZ6fcVjhiqONACY1sdIh
	BnK0aciS5BDyDB4jzGHQ6vx4tREvg/go/9RAwySMVbXg2GgZCZnXWf64o/l6IYxju1mXXQec5Dm
	92DImflv3h3NeUo4iBX7BoSUMKDKaMIvmU7LagNiq/zsVydyF4SoZP/dlBwE+93vDHF8a3j+mi4
	W3WLaPoiIFZqBHvdWKqasoOc/MPD6/zyw7L+O8I2mqjpEnZ9gaY/PKoVcsThpge24bAr/0Q==
X-Received: by 2002:a05:701a:6991:20b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1bc0acc8a42mr1814462c88.15.1797513943435;
        Thu, 17 Dec 2026 05:25:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm17976121c88.13.2026.12.17.05.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Artem Andreenko <miolini@gmail.com>
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com
In-Reply-To: <20261216030530.4105-1-miolini@gmail.com>
References: <20261216030530.4105-1-miolini@gmail.com>
Subject: Re: [PATCH v2] test: add BPF event loop timeout test
Message-Id: <179751394266.83911.3444846366098889369.b4-ty@b4>
Date: Thu, 17 Dec 2026 06:25:42 -0700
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

On Tue, 15 Dec 2026 19:05:30 -0800, Artem Andreenko wrote:
> Add test/bpf_loop_timeout.c and test/bpf-progs/loop_timeout.bpf.c
> covering absolute host-time deadlines, already-expired deadlines,
> early CQE wakeups, wait_res reset across iterations, and invalid flags
> (-EINVAL) for io_uring_bpf_ops.

Applied to master, thanks!

[1/1] test: add BPF event loop timeout test
      commit: b268433b99684bdc440ae5a2b7bc33590c03f2aa

Best regards,
-- 
Jens Axboe




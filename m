Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908744;
	b=xWbpCQuQGmInTDSkrToL9VCyi4mP27qKDrD8+d7a/nh+T4y7sGeNhWUxWKtkPOfte5et
	 0qLzMSgIv3oz521+srXWn+EN0ItpajMFunRHuLY5bJ2QK36al1KB0GYBJB9ODRXEnK7wb
	 8b2/YxbHWxOA30Db8bogkWDrNKP8OHWlGBALL1wJ3gWvJmeiKud/NQgAn2VksN3tb7CFJ
	 wJEq0ktG4ooPEc53QBQTZBsSOi0pvj1v+LpjS5rDeNCgi1O75R6pyrODJAqjmcDB4N09H
	 8hlXzaE2B6vnAWUamQVlB1QuadllKt6F6PWF9nH7rbO58lVG0eUfhurrqwhHO7XK3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=+D0NVKE9s0/CUu4fuBYwaNe72YycmdrpLW64Uamysvo=;
	b=wsORBX3XwW1aMv+Mcj7xVad8UYlj1IM0yyO529BQ3ZBelQ6K/LNNpAj9ATFCdDZLBurO
	 66kYXiIga2P+fP3TtfgzLQoCc+dRhHF60bn6ams6ikxUEm+aqB3PdHsGKcf0nTZ/Mu0bm
	 vYR8W2DtcJ3Eo2kVLoGj3RvVCYSSod+2RgDAYbVdbwvuvbaCM8fEvG+lnWbmvxdWgQmER
	 5SPq3c+oquaiHaaphWVhN/zrLI30DkMhFYH2bC5BdhKcCZYAUOStcjrXw9Qp6nr1QqKan
	 uuX8kMEvvAZVENpWXCyftyl3LBHuUVFMXfPbUIzOO+cmAaS61WEwhK/rSQe9A4gYvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cD4sXSY8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D94606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cD4sXSY8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso21119605eec.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798908743; x=1799513543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+D0NVKE9s0/CUu4fuBYwaNe72YycmdrpLW64Uamysvo=;
        b=cD4sXSY8JmU1kNkxgT5H9/ZKIVt8W73HvKlTyNxxuiDA0MSlkmO4J651y1z6eLTW9P
         3occdNNJg3wG3FmD+EfmpliJgr4Vv1h9ISDD0IjCzpqNEy5B8xWHFP1gdVCTxueFa3GM
         B5nlSDTwz+0vYqEOW0fXUQhIGaOvdoa1OwM914pcp+K+2jbhaZTTWVPcTkStKAEjp6rP
         X4oUAOqXjv/n7NdQSlUZ8xtbIK+MNK/HINQZMENJ0/O1ONt2G0r6jeocdzKMtrIwDz6v
         Mq70f5S6salM4LVuQQNPb6srdcTXAjSu4mQA1F55loyenOUszHsw70IdoevK7qLbyfip
         L0ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908743; x=1799513543;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+D0NVKE9s0/CUu4fuBYwaNe72YycmdrpLW64Uamysvo=;
        b=uJ70raCuFI89dqo/B/OdCMbYztheROUnKhiwEVGH76bD1dFYl+Ap0+2ZOjDMZ2PCry
         GHq//Pi8vBRpUN+ktaAkMjrgNOWj50Qo0z5enN5CHdM0vTvMWpqNofz81mYEPGnGt9Dn
         D4HHEfMDI/ww/hl+9hu/VyY3m62SXiHT6h/OTlpQALrnZOf5SoQ8DqUJAa//DwqxY7lj
         IpAShl+6ioz4t2Zv5gZlIDfTUGyYVZqC3xBucdgM4j/04He7NUR0Nue8Ihck/CgXZdDW
         +/ERHjnDOMP2873Au0q5C8BQmqFFV0KoEz+hHlSHreNtAVQdDsQ7iDxxMKzHZj/EE6Lv
         8VBA==
X-Gm-Message-State: AB4q+uHiTJF/JUofXz6lRlL8SuELwVt/sAI0xol050QAdd3l/r3BpMWO
	wr9iMGPZZtCL7RELkSJiLnEzcRDndK9tZPlsgndetGupfliiCM1yiflRLj1wEQ1UDRSCaGvhHRP
	jSIfypG0=
X-Gm-Gg: AZFdTZeEqTijoBIZV4+X6NPUv3a6NcivcPz5J2pZeOZW/XYsO62LTVPaQX3Hx3X4A7N
	veeBuG/YCUdlerzPY6AmvDmdBiUDvNd7d2OPzOLA8tY+rZD5ItpLACZdvYdl1GatsyAQL83ACsT
	kH0WfxDc02GL2FBhGsN4YYNYYFjb8BpA81J9L7mh6iXkwalxx3sguuYU25TFeqhOD8dZCxzgz0w
	TAmcPtHiIxFkLnODLvHtUJTd20dqOumu89/r5R1BlOd2Z9+S2aHNEMAd4QJ/E4Du5p/TQx8bVFe
	4G2cQNIDU11apd+B5/YJRrhXtLcMwtXOc1XS0H8QVedu9YVLHlTLbjA/VPTqHGWBMzmdF04vfk2
	rGhkLJwoBFttSgGrMwIfOktoOZLP8EcBx2eGdGs/bpOoqsv1N6I7CGRbREcJ0Cqqx45Olz2NDG3
	gcTD6+fstmd5ZpTCynE/QeZ6KrX5O4JNkLpv7nyENcDV45BVI7aAkfcVXFf4jkctmWV7J79Wou0
	lx9/fdUPJE17cTir9RfgPvftYCwYVtG+Vv1YdTM+GTjodf2MeoFpxmqkGEu2ocNcxD/ICo/w6Ud
	zastMsgM7n/yv/NbqG4/wCFQCtlWRlw8KURhwhDEdPOg6+wpAIsUpSXyJJDsA3lbbYW+fPmpixk
	FRGgWKJv4OZDBfR60uVqakWmWLH/kPKLrLvy61EV9RknfrxI8A7cuBpjcBt7AtaiZfKRW6vHQ
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr50749545eec.17.1798908742976;
        Sat, 02 Jan 2027 08:52:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm72083705eec.10.2027.01.02.08.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:52:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Adethya Srinivasan <adet383@gmail.com>
Cc: io-uring@vger.kernel.org, Josef Bacik <josef@bacik.io>
In-Reply-To: <20270102103339.f65efafed4a9-1-adet383@gmail.com>
References: <20270102103339.f65efafed4a9-1-adet383@gmail.com>
Subject: Re: [PATCH] io_uring/wait: end min_wait if CQEs are already in the
 ring
Message-Id: <179890874197.645747.9608216989506345373.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:52:21 -0700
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

On Sat, 02 Jan 2027 10:35:07 +0000, Adethya Srinivasan wrote:
> A wait with min_wait_usec and a longer timeout returns once min_wait has
> passed if the CQ ring holds any event, including CQEs posted before the
> wait started. Since commit 83cce67298ab ("io_uring/wait: no early -ETIME
> if min_wait finds work"), that is no longer so if task_work is pending
> when min_wait expires: io_cqring_min_timer_wakeup() wakes the task to run
> it and from then on waits for a new CQE, without looking at what is in the
> ring. If running the work posts nothing, the task goes back to sleep and
> io_uring_enter() only returns when the full timeout expires, or when
> something else is posted or a signal arrives.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/wait: end min_wait if CQEs are already in the ring
      commit: 9ea32913638610442b02c8092ed5ef9a997c64ad

Best regards,
-- 
Jens Axboe




Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011229;
	b=fYePi/QzdgyGj8cr+doSS+D8sA87Yb2KvHMBgbv7Tx9hj0NWSpfnuzK97p3dICarbS2O
	 AiRSWzflq0igBsE43wGQ7U6aTcYzdCnChFvhASa7Q6Mu/tY7j9zmEG4wsfv6Goyc8xFyf
	 U1r+hsldOlDJDMO4WeP/RxGPBMuESEyMw9s8U3lifUndgkuzcIB9+Uwuujus6Zpp9WvRz
	 TI9vov6MH9F1O2twNGGOCc/7GmHZv2nwfzZDm1kNxMxVv6qNxUJU+aK9PfhDTS5yYWRvO
	 LOPgKtohdfRkO1jWWgco72kIJcuKwHP+Eqqj5le9ScqhN0hJHkQR8cd1u60w78fyHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011229;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+dvUFAe5ABG4MZ4eLVS8gq22C3WNf1ZK4RG18xXyy2I=;
	b=Sb5orJGI6iYWZdgDtPRHMlj0x5jCW17h6dNsvKBScJTHDneoR/DubOWP0YYXKIXWACjj
	 9eDlAlreefJDW4Ud31CxcDnq3j3r7qcnC0uCbnuIdp/OTu7uyAQDMzq+IsvHIFBWB0eWq
	 PAZQJ4uCeOke/AJzfgIwuT1IBGBtl/6w3FLlCgde0HV6Gzzl6IRTnO4J5tJTI3jkHaHOr
	 Y6uj3aCJ8tRTiA8ZIKDjYhTnii4PMtYSYjZu053AtX2PjZYEfTWwOcO9N/FOylxLZs7Je
	 MYvBntWiHEEqxHlEXGKMBf6t1X3LcGcNFLNQGZviByclaK6MG1Dm3UD+4oPTHwL1YHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V48ZvX50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C969A606A31A
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 17:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V48ZvX50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B30F1F01562;
	Fri, 11 Dec 2026 17:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011229;
	bh=+dvUFAe5ABG4MZ4eLVS8gq22C3WNf1ZK4RG18xXyy2I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=V48ZvX50l2Q/f/6rsB5dL5A39KwsFzaN9XBR2REO+k8F7ciTVGrs7dS4sMa/0IGWe
	 tvr2v6urW+qNlYQx4UPa8DqwHGWFHwpcLlAW4U8hfqcwuASiLSFOq9DDhielLmXXLn
	 YwG+4rboQ7p7SURYm+Oka9jj1JPoqeS1wBWMxHsr5qvrAUUYTJyr4ozisS0xFt+4j8
	 rbxgoKDvCAGflEEVydNXbjWzs8jA1LbP9qUD3Mq/+FuC2XDaTgljcunceEMhK7e4me
	 cS5dmxPRaEcm6zgO1N8cMpd7btPc1hp6jO0saiGiVJz699ncOTSho31WgqiouiBUL4
	 9IOZ+SNl+ZYOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C97391B071;
	Fri, 11 Dec 2026 17:47:09 +0000 (UTC)
Subject: Re: [GIT PULL] io_uring fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <c62ba6d2-8a2d-40da-a6fa-d66a34ff3d42@kernel.dk>
References: <c62ba6d2-8a2d-40da-a6fa-d66a34ff3d42@kernel.dk>
X-PR-Tracked-List-Id: <io-uring.vger.kernel.org>
X-PR-Tracked-Message-Id: <c62ba6d2-8a2d-40da-a6fa-d66a34ff3d42@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261210
X-PR-Tracked-Commit-Id: b24e8943f90105a06677ab3c187ee8f93a4f2183
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f6e920828dab9ea0fedd8ed91cd9a1d22c68e10a
Message-Id: <179701122790.843299.4147386988128711141.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:47:07 +0000
To: Jens Axboe <axboe@kernel.dk>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, io-uring <io-uring@vger.kernel.org>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 09:50:57 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261210

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f6e920828dab9ea0fedd8ed91cd9a1d22c68e10a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

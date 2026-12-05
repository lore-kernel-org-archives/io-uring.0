Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505481;
	b=llEKHfat2qMjFM6zZYulskhdNoNxjFUSQEGbfkbf7Q48oFCglmyH4e7iS3UZZCDzUnlm
	 hm8oSbaDGrOdflfTf77gIvLCS/bH3PxQVJhV2d18rpwrf6O/GIPXi6C0gKRE0UbnNSpqI
	 pGNf308L1gjwtJfd876jHR5dKU/XZL10QNE5jL38vzN3sKpfD+daHyRhMXFkn8ef4Yabf
	 pp5UN+oIcktUHw7A0nihvXmCiDxZbFBjfo/Rq88bZm6ZQe5eT4e57KSa1mhjPgZ4OFx8k
	 HkzudUO+KbjhJU3yiU9d3bjZ9f4FDOwHKELj3K7Jz2wmyLGVxAdl8YT+7hlCrPx5+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505481;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=B3Gb6441fMfEhbpnHSyFg9Ch/X6/izezNREwB2WjchI=;
	b=NutQQ07U8y8oBrmBQndLjJbylvamFEFTOf5L9Nt0YNoD2m/oH6Y0jRgrWhGNPnfP21cT
	 wR/gdmvW/+JypLtSL4ee+Bky5zzjp0PqBXOMDF0waai8+9kvjDSIk25Psqym5vrVH8g+v
	 D/79koWjGMrToNFmhMFkiZeUDI0PqDH0ji5keXXvQ3ND+IGlBQcAX4sko5dHwODOiUExo
	 B4zlbYON/fDG19yuipd7+btEIluQCAeckmh7HF0bHXldQ6zr3T4ToUQyquJR4rRH1hyHz
	 JGVkTp6ishysVjmI9behQbkg2XDVbd3odIUfgJLJsio9k2YGaSgAXIHFslDxBUqL0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4bsF+Xv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1435606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 21:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4bsF+Xv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADAD31F0092B;
	Sat,  5 Dec 2026 21:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505481;
	bh=B3Gb6441fMfEhbpnHSyFg9Ch/X6/izezNREwB2WjchI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=U4bsF+Xv7x4dpCJw3FXXYlREwBclzOqcbO1U+gkRITtQ9Yfl9miF6r0xJ88WCKe0M
	 ynjeX0PZ+0O0D8OVjgJBAwHBUtUO9CGh27OppiyfpiCZGVaYqPej2VdF3YBgzA/Y7/
	 5rROVVQXTwUpNZyIllfcbbhMpjrDavZ5KYSypnENzxTFGSlqgjJoSfvMLytlhkojLb
	 3EyQmBV3QlGdXO1GtsgFXV/yh7x3pRraiHAhEM5rhpp1db5dFo1dWK8p8FeUc33F0w
	 JRPiCGaH2I0lH8LMuKMuXfq86g9E+en6bF3rQOHWWQl+/6zl9VH7pUW6zj/pNqorhq
	 ovESW9W8gkExg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC23808236;
	Sat,  5 Dec 2026 21:18:01 +0000 (UTC)
Subject: Re: [GIT PULL] io_uring fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <8183221b-d4f0-4d82-aca6-d0768216590d@kernel.dk>
References: <8183221b-d4f0-4d82-aca6-d0768216590d@kernel.dk>
X-PR-Tracked-List-Id: <io-uring.vger.kernel.org>
X-PR-Tracked-Message-Id: <8183221b-d4f0-4d82-aca6-d0768216590d@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261205
X-PR-Tracked-Commit-Id: fc66b07da5f49aed1740b2007bf69e8774e17a1b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 29217cb8ce52b0999dde69071d2c4ed2452c4fdb
Message-Id: <179650548008.2352854.16409707228958989103.pr-tracker-bot@kernel.org>
Date: Sat, 05 Dec 2026 21:18:00 +0000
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

The pull request you sent on Sat, 5 Dec 2026 11:49:56 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261205

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/29217cb8ce52b0999dde69071d2c4ed2452c4fdb

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

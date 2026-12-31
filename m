Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740784;
	b=Z/w96EpWEXEBiul8xawczPkQxBpgRJRiajC0a5tvhOKwacUJGOT4V17g7eSfGd+aXPof
	 Gu1Cd39ELM8f6of2GZQYOS/3t5YU8dyseowfbi6dr9gfpvc/SusZeWSB9Xdihhfv39sm2
	 DqJcKz2SO+wkyquzg4lxjsBPKu3Sr5k8V6hfk1AUH4ms42tzTmm3uyoQlsp322TOzrtJ5
	 YZBBuKy3DWx2hYlZeyaqHoALIZSzk3+CbVNKAP3QMx7MnBhgP3Rb8gnLMdnC9RZ9TsyWz
	 3R3wSdtQMOpc8lQIOckg0kOJOGVmCUCETB64zQlj8ZuQNNrjSFHb3t8uYXvrq9Km5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740784;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9KiSBIpQ7VaeT8eQov+pADSRZ6NTCxp1NDaWnH5AFtI=;
	b=FXM0rLV4v64CE52+q6B8H33nEtGLasujZci6mPpjlNuhdt7DwaLU9wIOoLXc/mlsXWjA
	 DGM0Mz9C9hwj3kAOQ8fEFdGzjuHpjShTs2KjInNtlf7lthn6gSUY5nCI7tlGYeXmyt4MJ
	 1QWvztRcPs912ex4uhh0NXvMcHRq53zEE+7KRH8bWdSDDjgPf8G7njEEHSWq1aLyJjzuS
	 v3KWXAbCz+oPK649y++sK/jOymtYBKAj3tN7Z1toRk4QL5MRpU4UJ5J9AH5cQN8MweQm7
	 r1GrXMoqnDHKMidexOAbg38IcjAXhUgOBdBMKN1aSKbUrKIVq4xCyhTZ2vD5RL24CpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TZj/eNp5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C96606A687
	for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 18:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZj/eNp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ABE1F000D2;
	Thu, 31 Dec 2026 18:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740784;
	bh=9KiSBIpQ7VaeT8eQov+pADSRZ6NTCxp1NDaWnH5AFtI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=TZj/eNp5Z/+yUqVPq05LIDbZVSYHyi8XxVrE9Sz7Y/iA8DbSb/M4C8n1C4rEMJEj/
	 bZCY9VNdY/dAQOBQBfEC333ssg7XSQFEaGKavtUASMg/0qPk5h6sxC+unVGHAxtRZw
	 6kQtX3wyl6YXoDTcCT5eq+Wv+W9uUovivmybHPbJsSaQSMQjpwtupkoDzfp3VPbwvg
	 eG4U98vF7iXxilszd0Mff1znA3nUgVnvto1CGIwLVyNWRH1FLHxPNmS1OW5Tcd1LXH
	 YbR9UaVhlDtolDDfBtgtVhXltglYJW313cs5fJKV+bhmsY53zonSpAs2R8psjQdbWv
	 NQTaPIx8xibjg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C90380820F;
	Thu, 31 Dec 2026 18:13:03 +0000 (UTC)
Subject: Re: [GIT PULL] io_uring fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <156a3c3a-e6c4-4d31-a391-5c335f0637d4@kernel.dk>
References: <156a3c3a-e6c4-4d31-a391-5c335f0637d4@kernel.dk>
X-PR-Tracked-List-Id: <io-uring.vger.kernel.org>
X-PR-Tracked-Message-Id: <156a3c3a-e6c4-4d31-a391-5c335f0637d4@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.5-20261230
X-PR-Tracked-Commit-Id: eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a30bcfcd6b8256dc4a0694ed19daf0cac77abcd3
Message-Id: <179874078254.4127815.10081255559919116856.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:13:02 +0000
To: Jens Axboe <axboe@kernel.dk>
Cc: torvalds@linux-foundation.org, io-uring@vger.kernel.org
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 30 Dec 2026 19:14:15 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.5-20261230

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a30bcfcd6b8256dc4a0694ed19daf0cac77abcd3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

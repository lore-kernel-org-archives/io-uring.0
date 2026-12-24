Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080356;
	b=TOKxgy7XxKhTzcUKIC2B2supDA12TFAYqIRxk5yrkuKJ3dAqu7UjjhyB4ltj46MbsIHB
	 oWjr8xZ7fU50mVyx+PEBmRwZPpgAkxHFo2UygnlCv+aEw951LRiWiOmWK0VghEbXmExfx
	 cik/7pw/B3L9A6/AiWVJm2pZnlIcPv3yXQZqd7BI8+D5QmwYoBoEa7jMYf89+wgRpIriE
	 iap3+UFaBBisljZtXYle/jshOZ0+ZoDLjDFV+6uWPP9rrO+60JbNwCgGVX6KNQ4NuyFGe
	 xOLCA24WFLJwJwMc4Ib+22Y0OnSiFnC3L0EDwB9P2m1Z9/n1yOQGD4Yd00e61pK5sYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080356;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pdfBIIOVEo14GW6MViotBGra8i8avcWbRgES6qHOWeg=;
	b=jcIyDmTA3G/AP4JiBZq2HBUdykT6pfCLBZqPo67kHfzHWBx7KVE6D7+eGUGV8EULZqIl
	 peT0fdqLnr+fXZEx2jqY55MblEgKw/l9PZKRHh+lYoIPbyOosXtqnDI5ia9Tp658qJOKS
	 GDh+zhpq67CSPvY6PCqKe3t2/0xlfBX0xpwVaNWvv2G/EQv+JHRmgZRSPmCBP2gCYGgpd
	 sgGgOVaInX787mJa6zkGKdCf/hzVgWQnZST8NlMfSQcGSQ6xbnI0jVB2AOCRpWV8EsnA0
	 sol8xTHk5DcezvAAWh5lWdWIARu4vSHvtztBppr439+G4DLy0w7y74VOYFZR6ngYKeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jex54rG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E8A606A336
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 02:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jex54rG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004D31F000DA;
	Thu, 24 Dec 2026 02:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080356;
	bh=pdfBIIOVEo14GW6MViotBGra8i8avcWbRgES6qHOWeg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jex54rG+JfhQfP5qROs5lI1ODUzS9qea99T7BSUHdOZSgHIvtBMyJKJSnYFdBl0gw
	 5bo0Ggqg1xjl34HXkig+nIv61YrNAc4dw17PtfAPMzftRMzwZvCZ06JQfrroXS8IRY
	 YE7zGCdwvV2LyHN3bRHDll0RM/cFDwJIS14mdtCUCShuGylQZmBH6oclbY1UHd56V/
	 IuzOd/ETuOTINK9NcRqr/gX/UcdkijkomuUAQHb0TymOjxkgViTeB79kUMIPrbrhMd
	 mXYvvvfM/Rt8Cc6qDeyOhTaxmjLzSTa/v/iP4ofN4nRjz+poKd7kwU9kE1s17LYPa3
	 bRYchN5mmVJHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9DDD3808236;
	Thu, 24 Dec 2026 02:45:55 +0000 (UTC)
Subject: Re: [GIT PULL] io_uring updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
X-PR-Tracked-List-Id: <io-uring.vger.kernel.org>
X-PR-Tracked-Message-Id: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/io_uring-20261221
X-PR-Tracked-Commit-Id: 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 902b6b938e50b59e47d86d701f9ad36f24d57a48
Message-Id: <179808035451.2115321.13647092244321604822.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:45:54 +0000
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

The pull request you sent on Mon, 21 Dec 2026 13:41:05 -0700:

> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/for-7.5/io_uring-20261221

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/902b6b938e50b59e47d86d701f9ad36f24d57a48

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

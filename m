Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597468;
	b=ERtAZS/ans+O6IiOgiJW0rAaEayy+MRg7fNdnlqy+aps+8IR4E8WSzn7/K4pm3ayApL0
	 C3nPZNFEMeLi092jB7wWVkIoEXhdugMQLoRWpL98yuwZD6XkBHwV7Wq/RO/As5aRnp0ek
	 dwBRc8EoDWgwT2/qvQlD7CprzfMIogDYUH5AxWE7SuwySOCuLF1Q4QPlnJSAooj1N5nd2
	 eXzGAm6aPN4Of4HSEsI2LS37tBMOVhnf60Txaf1cdSealcr2/9ejVfVDY1/5SF3Dfs1h9
	 u3kcOL0ohS1fbA7nMVLTWenj33faZ+oI9U1HfsRlqsNGE7HlDdAIfi4VEjCp/EED1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597468;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7+ZJtun4V89tOoFbFoHXyqK2Gh8xVsEb/076CjNyxeA=;
	b=drwXA52/6IXXIhu2Vz0jvsJr3iy2qrKbjrJrZ1uiKL//+JRzXCNCNsZ9uBWm91WJqBiG
	 fjxlbVxaOj+gBOHV9vfD1YYp5lNA4zxkbGTPr46vJDQuQXyQBVfdvcaa+0//b7/nN2Ueq
	 EKc0iezbpo8SB5bKHDoGqQ1e4NQftwtx6M9EvNK04+OtH7sPZL9JEIhrm+LPP/xCUodLv
	 6OjpkZo5/l8Wrdf/r8WEkEerStNTt4DI8+350lRPd7EQ0IMklufiJ5cROjgxWiriK9yPn
	 2jSSQEhfYK7NcP1p9SGpG5m0c75eIk/rV4V4dNLQW1sqaR3vJPTR2BOpc2apY1ywQ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR5IsGpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D3C606A33F;
	Sun,  6 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR5IsGpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287931F00A18;
	Sun,  6 Dec 2026 22:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597468;
	bh=7+ZJtun4V89tOoFbFoHXyqK2Gh8xVsEb/076CjNyxeA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZR5IsGpLtm6Qd4ozY2RILE3HZeZRMRTdvK9oWyNb6ab9qphusC3K/7Wz5/GFC/3/9
	 xHiizAz6gmXaX2rhUhVOIMtIFz55AKQppNG4UTD7XDiEoHLl/8bICG0bGFQGY5o2Ea
	 vKhqjpG8lAH1dV23hcvY9o3bxz0O1aT5Q+/3Jc9kkAZBJRolJr2ft5xtJxlWFdiWkh
	 ID2kOMWZmC7Zld/fOAnB6Y9oW4Id/wJrfWfpmwT28pBUlKhb+vTxqqSJ1jfOiUFXn5
	 9n1m4WCg7FW3K5eeAiDbVSI3Yl8lhCWx/Fp/mxHMiyf42fCTiHhlS98SAA34uwkK9J
	 3+g5yryQQIuNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA9E3808236;
	Sun,  6 Dec 2026 22:51:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179659746690.2792667.14375865692750098993.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 22:51:06 +0000
References: 
 <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
In-Reply-To: 
 <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, axboe@kernel.dk, netdev@vger.kernel.org

Hello:

This patch was applied to bpf/bpf.git (master)
by Jens Axboe <axboe@kernel.dk>:

On Thu,  3 Dec 2026 12:38:24 +0000 you wrote:
> dma-bufs follow different synchronisation rules comparing to normal
> memory, the user accessing it must use proper API like
> DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
> dma_sync_*() family of helpers.
> 
> Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
> 
> [...]

Here is the summary with links:
  - [io_uring,v2,1/1] io_uring/zcrx: don't sync dma-bufs
    https://git.kernel.org/bpf/bpf/c/7e3dc305a86e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



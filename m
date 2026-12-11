Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023917;
	b=CTP9uwWKa1P1BDnvTSDqllijmauGD0x55wAsS34hMrB8f+rcyBTRgdwaJGcyJ1dz+GIG
	 OB79nMb0MMYll62mmrRUqldinYzeaGeUUiBFNeITW24676ebNCkOBGUn2e5lmkWsoM1kP
	 OiQWBzlObDHh1sm32deqvIFex6v/HnByvtMOOOdRahZUA75+euRw9mRXhbJ7WYkICzEF3
	 CRSfO477Gfjyu0muNjEnfj/OTuV5BVNq12H5OH+hr+LFGs5rjTfPusNJcuAGZY2SiWUzI
	 GPcf5lNG/HQg+Qa3AIdcVM82cmIC84QXmrbPKEAWoEJ3ljCbn03DRR90l/XpiFqLT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
	b=5P6nRDxxEefDtmSfsbE/y2Wxf7F2GBUWH3s3xYzfhbP/dBYrzSlHGMHt/pAtH10WabAa
	 3Z+LMpNs1d0ctjAIep0j2HnpVZfelaw3g+7b1J+bBSHg3rTNNwQXtYaFV79+6MoQiLxan
	 VpQLAH8pjEDZdnsf2s1qOjp++8Vms8HkSTKtcDwVauCXJkI/hHRrRT/T/rBM1z+DJS1zh
	 GeuXlCl5mhs66oi1N1bgZ8kEkCeexzWtpGm4FgysZ6nc84izXQRNlXqSG2S7U6kmbOUQq
	 +mLhcwv54KkFxmytNQ3ySG9gBMIiCF6WUP4kgA/eXp1n9V1DVt/jurs/B+1ZMx6sKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEZu0TUf;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E2F606A325
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 21:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E2F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEZu0TUf
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so1018120a91.3
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 13:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023916; x=1797628716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
        b=qEZu0TUfzn3rURTok/TLPC5a+J7UPM5iygoW4WsMjIwkmErhSf6NJM+13mkg5+z/KV
         s4EFzhW69rC1vPAypGN6zxLOfIy2C6cJG9ByXN40KtDd05EaAlJmySgzNRr8h3+mSV73
         Z2tIpCMPHYfcOpDrojH8S2Kv2wwzlpob56KzoWbmPePohhkO2Xhjs7fvTBdrYUn0tVSg
         xW76EzXhMjZfD3paAWNngSnvQOKb1jlu2u5VNoR3ok8DVwoonnWFXybwwpt398Zy6Og6
         AORVhWPxj1ImGmOF/lvqE9gu548L4Quk6TS2kgSUNntpAryQ9xvnWeLAksQfIutF7/bT
         1zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023916; x=1797628716;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clULb3vU0x+NvqAco/w1bmdYUDyptIBxCA1rAXD/42U=;
        b=iB0g1kddO2VElwkr30FDjvFKASTMGfKfnnCoMwlpmCLmM5X1iRmU96mCCSnQbxPXpM
         Z8PVionZoIMG4cuhwa7wuvQ869+zVJVNuypJ+CJzciyB8J7pgEysVFrdrcKVBj9JABiJ
         YuvKcJNc9a9Qrr8IURo5YC/hcQgKneOVfqKZp8nHMFRjZf2p004MTxyKUmogPV+0bH0w
         Gmvs5Gc3WYl1jMJ4MCYjTgvDhk7H0AtudnHRUdBrWGTWcnll6MkfBzspARZV11tTyRq0
         rV7EzXVRWhbbO02cE/jJhkyCIuw6eKGqeKCMgOWuOmb3gQm8qVXsIDWWbivYm74w1o1Y
         z6UQ==
X-Gm-Message-State: AB4q+uH+05YYl+DxJXcQH6Ek18CfImCG+rwwVhtxYQfqDQ01K3SqY32Y
	3CJbGcBaSjybqkrWkIJ4kbGGjdc9sggK1xXY4AaA04eNvAi49r3nKFxlg31jQkVGs8QrGi/hz6m
	Dz3KXg30=
X-Gm-Gg: AZFdTZc1QQpMTvrxNLLFxx6HbCrbljzzDDJDmowGcjlIxA0mehcmf6lwAOSomBc+1by
	r4Wrw5rMxVTj4rcYCJUQUc28CwqsPuZ6OeJv+AKFdT5IYZuIuJpRtLgoqWq+hh/czlE4wFvszzM
	/5IxtnxTJUSyz7LDXfeKB6NZUITo349CsUz9aTZWqyBptrpJ/FG8JQsroP9xCtAnd4pP02U4VOS
	FKHjvYmmixxyXvbpg6hAyTKzual6/mLvr7ovyRB3EdcCBjWZHpK0PUsA5m2FFE/8T9NrWyO6rml
	vtAPCHNIWMt780SddOa/rXqCBnweg6wlHn8wvUlmK+hVIc7XJxfZrHwrCpZSGyFSo3A5QZuUgAo
	WeDytvQp2tkuEIHK1U2yEyiQT3Ts5ATX3zL/ffmwDPPXCFVQRqU7K++FAjf8Qfspba5miuV4wlN
	fr9rlmhdXT5iza8+TRHPSAl8d7ki7j89gES8AEn8+xnzPNfiAec7ODqvJJEDXI+384J24efk4Yk
	QblLleU5YmGk2Rt2SqNdv/jfbRUrh8gvrYXMvd7JxJyh2AisNkwDmKm/GBrib4WUKhczwfJ7oWx
	Jppz1/vV4rFqeRwYviSwTL4iJH/WHGdobuQaxQDRlswOdAhIbxGkb641Jm5EyyVHHZte5wEzI4G
	DoUUm7+2G9/gDRLYQf2NYHBYZJGKEAWgaZYrIa5+xV0RIbqvO
X-Received: by 2002:a17:90a:d88c:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b8ba834872mr3462671a91.57.1797023916120;
        Fri, 11 Dec 2026 13:18:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm1724737a91.11.2026.12.11.13.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:18:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tuan Phong <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261210033010.11201-1-phongforwork06@gmail.com>
References: <20261210033010.11201-1-phongforwork06@gmail.com>
Subject: Re: [PATCH liburing] test: add io_uring struct_ops BPF_F_LINK link
 ownership test
Message-Id: <179702391446.372865.8700474304839719868.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:18:34 -0700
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


On Wed, 09 Dec 2026 22:30:10 -0500, Tuan Phong wrote:
> A BPF_F_LINK io_uring struct_ops map stores a numeric ring_fd that the
> kernel re-resolves with fget() on every registration. A ring installed
> through one link can be destroyed, the same fd number reused for a second
> ring installed through a second link on the same map, and then closing the
> first, now stale, link tore down the second ring's registration, because
> the kernel unregister path ejected whatever the map pointed at rather than
> the registration the detached link had made.
> 
> [...]

Applied, thanks!

[1/1] test: add io_uring struct_ops BPF_F_LINK link ownership test
      commit: 02b642b87f71313ca23b79fe0a55f3c2b52ae2f4

Best regards,
-- 
Jens Axboe




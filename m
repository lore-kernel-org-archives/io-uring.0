Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685862;
	b=k3qO849j5IraO91sodAZ8srl7AsPBSbDpSfgKiusRuQJdOUGyxDArXjA8TeFFQOHoou5
	 MM9312zlOAGlgmV3JvAIiV/kmxRzGKOg2SUtBe2xQX6cFKW4qGptK64MYaoPg60oRAcKw
	 nPk/m0hsadTQ4zbfRNN7YeCib8DUCSSRuZYaS/hHvE/AfLwISY+UQtKFGuyRc8WQO0lBt
	 cC6Lcp9hajagjPNU75rilOb2wiuzGCQhPHM0+IfP+Ntc5Z6gl6zTaRHfahDD6hBpb3qos
	 /Lp3jyG5904pSY/0D9BeKpI78sfNrvTiFqhr0lkVq8UJtjxaXcM7h/9wI6sLOAUEb/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=D0jw0HcIrwwWzXWCzB/xFl/9IxvIRXuFG5LigHd9p4I=;
	b=lTz8+Xd+qzUuZKmnFw7bKHcnuPvJ8r1Q+zCdnC7O1MLLBf/uTLk7EayEOwZoUjxVz+iO
	 MO+GxbUvFAWiAyTWKzWuJlilCa+gCEKbwwhFEQQh8SHY1YBxQZdGyzS83ocIIFsP7+GWF
	 WwnXK7IK+71os53cy2ydHAz7qYS2m8LkGKpFP9mKVWkaGXflW+IiLKN/G6TLN7seoAP8Z
	 vsvgvX2L3njMdBF2ebQB7bYT0J9vYWU9YAf5ehj/Fm1/3YrC6wnvLaELY4Ze2S5Po27eO
	 tS95HKJhNsBo+pxyDIg/uKt50+bONML2xK/dYOIIzAdP7gegWeAkFMVyL2Hf06qRidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ct8mYuTB;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1681606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 23:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1681606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ct8mYuTB
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so5175041c88.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 15:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796685860; x=1797290660; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0jw0HcIrwwWzXWCzB/xFl/9IxvIRXuFG5LigHd9p4I=;
        b=Ct8mYuTB2f2I+cVkAd2hUJLLiauL4jMxxvFIMlPJ19yHsqtDHFWlq6UsNdFUCO8XLG
         FryqcqLXU2da86IsXT7n4XUKlfAhjkVZsnWrbROnds7DZEnuV391xQRhoBTklXfdfFUO
         V1rdvWWqoMWmWbVPnq+m9kZnUHyZ047oTBBSvtZnZ9c4t+uaCWrJKOhSTUU+CV3NNZMs
         yKXyDktDiSk6SGYPNwXpm/rLyIvWcrsJacS/fqm4+EdOfnA3LVo9OIB6bJWOwBhAyIM7
         F8Dx1tSZmDQMXxWaZVvFFG6MbocBxl+OGUkloAxbbr4MGErevSFPZOo36aKyEQ5iH6em
         Rz/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685860; x=1797290660;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D0jw0HcIrwwWzXWCzB/xFl/9IxvIRXuFG5LigHd9p4I=;
        b=bx+6ZB/zePuxyWP+ueyeZWWpGyi/hNnTgogoKslF0PIRF2y0ifriDxKX8fRJnabPhX
         CAcLKlfuQB84FvdG9wszvY0IJCJIYwO7amoIcRHMh3o4+nA9BwiWXYXIPmrQJNNS84H1
         bfJQskBk19nlPviovo3LQc0S9+3nryRPqUFoGdlcWbtReCaNrJ8pAYD40rYXd8f6fMuV
         EYDL1iYUfwVJ+SM+iZUKuvk+dL2AegH8oPuOIRDARhPk2DW//Mzx/G/SZayY14rsH2Q9
         wua3tt/NbpoWISGCVkKPR5kUkKjP/S5zLeDbS+BJ2FXGcxqJzfB3oH4ySm6R6ZeagY+4
         9rmw==
X-Gm-Message-State: AB4q+uEjEDz4QW/IJ/LY4uJJOnYaNu6iyxqWcskWFV8QZkDVOU3caGVy
	5rf448IknhfPd0ZNi3e78oE9/53xG50sByIqFSSvcTllkehDlSod9Q7kP4F8Lr0mytaYxwrnHX3
	lbC0HNIQ=
X-Gm-Gg: AZFdTZeRh6ZcWazoxWipyTij+SZ3qYZ9hdQtuWrpjyxO/chj34ZMZca36iNahQmjdyu
	md7r1iOhIfBo7gwoJtWlCDdWFXkvWzTHwD1QIjZq+i2spfLCWOv636dIMMJMbiuTvverXxZ0pl+
	gh2zy0xcwONw+h6Wy0OQRfZV+f2mKazuFtfjnlnJfvyR26O0NLg1obs/KjU9dYM2aBlyL7ZZUYl
	Wkrpdg30e2eMi0IfxGZ/YP9sKOYV7Ci9K0YGM+UUjoTRAIBZGQcMfMUC2ahjYC3+bNSSoeARTJQ
	O1oHcxf9Avemf7amvaaZdOm5vSUhaZl6RYvv4PEEKGUEiyRgjouBDM7BUD5pbj7LfGDDkx0TZV7
	5uvS49ZjcsbsS+WQOcVBZ+aFArKCXkbwShyQFKnQJY1LTVPfb00v7d90yy51ZHQ9vOoNAX3g+TF
	UC8Hx0reYuz8+/KsJfLYR2QV5SuTf6rtQdZTExxt0Dw8zvd7rQF9EOrEiYgiC/1NhjDvivfyR8D
	NZLIFIu5czyLlSF9LxkgWjpHgiDlJTk27cbUQuQEWGMNeX10c07VVRUcNEi2MRC6pq9zooS7WFb
	Q5XYqY8/vkG61nO+a2fztldb9cCrjDh+SQxdEF/6JGhBIZd84o1hT2xP+VDSHDO8KbLOE+J04O1
	C3DMxZ7IU1FqZ/fsvn90aE2VxM2CZVmZTbw2ORHoVShyehceh
X-Received: by 2002:a05:7300:8811:b0:386:a70b:75dc with SMTP id 5a478bee46e88-3875212b893mr13205998eec.11.1796685859834;
        Mon, 07 Dec 2026 15:24:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm48211435eec.23.2026.12.07.15.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:24:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Juanlu Herrero <juanlu@fastmail.com>
Cc: asml.silence@gmail.com
In-Reply-To: <20261207191148.1995653-1-juanlu@fastmail.com>
References: <20261207191148.1995653-1-juanlu@fastmail.com>
Subject: Re: [PATCH liburing] test/zcrx: cover fallback reuse of queued
 returns
Message-Id: <179668585899.6619.9533795745701208135.b4-ty@b4>
Date: Mon, 07 Dec 2026 16:24:18 -0700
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


On Mon, 07 Dec 2026 11:11:47 -0800, Juanlu Herrero wrote:
> Check that NODEV copy fallback reuses a queued buffer return when the
> pool is exhausted, without an explicit refill-ring flush.
> 
> Link: https://lore.kernel.org/r/20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com

Applied, thanks!

[1/1] test/zcrx: cover fallback reuse of queued returns
      commit: cb993a8d3ba628d782eeb5d5d0496a7e911e7030

Best regards,
-- 
Jens Axboe




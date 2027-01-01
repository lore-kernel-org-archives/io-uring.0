Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833808;
	b=h4gFvPUzoAmKRRljg1OVE41mg1M01k4kT9Losu1i89rmH/q/09Xu1i14LANQKn3yLiFP
	 /51kjeB5hPzVQsgVwd99jIdACf5QvLpe8fKiNiX97h/kNSZfi/ihpnGVXlqFABvxW+gPv
	 kMbid+x9Mp7hcQ1Rql4B6GSfD+e35iUPKi2uJgUK/8qT+dp/20qAvuV74vey8q5fqiGw5
	 79k7CBWf6D7mQnVBkoV0i1K2kqKpzhmmqoYuMB0McLWlAt52kRtGkiC6p039+1OF8wOcx
	 F6ylDcSYkY1xyz8oDnZCAqGre7XdzwmTv55XzwF0BPt79b4FSA96pHcF3Ajh6JVNV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
	b=JSJVGkgh3mPtDRDGtjzaiY2I7trEzwLNcRdBiitO2ydkOPxxC6jAqmiMyHjDVdGzc01v
	 Exmak1URwOuhXlBe906qwkYcp7jqjHifnUEmR4c+Ox2xzkpYdPqmZbi0EDkdA6qlaZPHz
	 t/PwC2KoICGV+xSfqzG1V0bx8Hae+DrVBarHB+DfRzuddXvqoPzMsouxHpuRbCDzM3YYe
	 lTKPHBXf04dFLFFjhrx3lKCr8kZd2htUccBRdKVlG7jzBWaqjd3OcIF19k8giXtPOx4yv
	 h3XQpVnXX6+TJVZFXDqV+hFbvVQHI0V7KAxQP/M/2qeNjpY7Exf/C6IJimVz31Yso6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GlftUU1a;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D758F606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D758F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GlftUU1a
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-5864cc3a8beso5558508b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833807; x=1799438607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
        b=GlftUU1add3kr0B+WtNoj7irVit0OYFZDtZfc16jl75aOj6lP3lv/mYaS8Qz4nBvyn
         KFLEsANuCvC+Ope5z5NG7KSs7C2jC9E8eH4rO6mNDvs7qHSM/GGSss7b0b1fLeAq4EzU
         NVmSe3yiv+voK0UmgAHirc5ty7vasL3IkgAzhIC8GWq8nqsXm2HPSJDT5GefWTohc32x
         0fFLniQsIU9hVuSc0BjB3qNcwZhoKrAveUW7GRTSxide/7ALSkvJ8752hMkYtYietHdF
         FvZacuZmtc/JNK/RUo7hAtARaRGyN9GgMighHbR0PnxjhLpa+zKVhHuM6NVsXZOT4o6s
         Uvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833807; x=1799438607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1xFTqXG+wYtk3MZD9TANxTMWSANzQrmcRYp40Eevy0k=;
        b=oPUQ5WSxlQeZhZtL4STo9HkXF513Brs97FY4On2kKRxTDwIysJITzu+u4Fl3RfFzsb
         ps+Sf0dp2ft3d8fnL/X7z2sjiqFfOePMl2YG8g/VAj2CP7U/kPKwSDk6c2v8ljhADMLG
         siDr7L6MuRzs0EHA+PgwkO1cZaGG21noKT2EWfGDQjloeBvus7TCoNzIh4meL1GvZfKX
         Fzvah1q72IevdG/sRjPQtftBQMyS311SmT+3JdFmNecsIN4dZ4A0CFwUTTJ3EMOO5sDv
         4PNciu9SsAn63vyPVVTDEC+awbOVHQNs6bq673IF0FOsO+XXDkV5tEW0MEBWoYd73GsV
         kGcw==
X-Gm-Message-State: AB4q+uHvYoDZYaIWc2LMjWOtyGfZpCews0fHO9LobOr61q13C+foIbd+
	+9p/kN1VHBb5QHTU4fNleQoPdJ7SDGkLtb3mY9vxC1j32Kk+3O56GLZfoITERtg70qU=
X-Gm-Gg: AZFdTZep9o3Ztg9u1XecyRggsno/H8Cj3ODjrAF4fAc/Q0zBi1pObSVNf/2LBssODfV
	hUjMY3pbqT82iULeji/3jaqYPHwcFEEdewH1t8liN93Q8BCPxXng1Z8LG1cBKn8GXxOntm+B2Zv
	rWdZAKUWPtlhGOdt4KstgfMa9gZXjcFGqEOrwO8UE8vvkOj39Lj2GqeiFTJfuWp9VNUWgELHSoW
	areG4MX/PuulmUl57i929OuWonqsRV8FscvuAaGxjcOtCdDigG/KzOvbbJZ9A7bWRS87QSBt9Y9
	wx+b+GP2Kz0HFzxll8vQyjCQ2mrzS3/0qSvj49wRMakcImbbEV8PRoInrbz8uj7raWWozwCe19V
	o0igKwngSu/CaLFOV+lJzp0a2jdG6kq9Tr8IvT6OcIh6p7Q0IOsVqehSuNSAS2YqkcQt8IjtD9X
	rKoyV5Yg8KWn4J9b0N12KCkOIzMzKsvc0b1fwnMd4ioo3GaSL29nhHdOH7LHeLIhCVfdL8a/FK1
	x8vogKfxH19J/DtEjbnbC+1ZCr5epoqAlqj6k+VHchStgz2F/bVkY4Qv4ZTBqWwqsV/R0gGXEyz
	gVOlC2AaHxPC/5vvPZu+IGUZWruqNTijxA1JYvzneIIBdEYp/kmKsn7nPM+I+O4foL6juZbqtq9
	YR2aeKTPGA2J7hOJXm1QARhObHiBsUwMq7X4kYP+2VBfuC625UwtuQoRJ5tPybTzXP7fb+V0GtS
	J5NFQ=
X-Received: by 2002:a05:6808:5395:b0:580:4a63:5af4 with SMTP id 5614622812f47-589a049672bmr30613470b6e.9.1798833806859;
        Fri, 01 Jan 2027 12:03:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 03/10] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:11 +0000
Message-ID: <20270101200318.2874063-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 379931eb93d9..eee71634d590 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -488,8 +488,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

